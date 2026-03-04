import { Controller } from "@hotwired/stimulus"
import Map from 'ol/Map';
import View from 'ol/View';
import TileLayer from 'ol/layer/Tile';
import VectorLayer from 'ol/layer/Vector';
import VectorSource from 'ol/source/Vector';
import OSM from 'ol/source/OSM';
import Feature from 'ol/Feature';
import Point from 'ol/geom/Point';
import { fromLonLat } from 'ol/proj';
import { Style, Fill, Stroke, Circle, Icon, Text } from 'ol/style';

function heatColor(t) {
  if (t < 0.33) {
    const s = t / 0.33;
    return [Math.round(80 + 130 * s), Math.round(180 + 20 * s), 50];
  } else if (t < 0.66) {
    const s = (t - 0.33) / 0.33;
    return [210, Math.round(200 - 80 * s), Math.round(50 - 20 * s)];
  } else {
    const s = (t - 0.66) / 0.34;
    return [Math.round(210 + 45 * s), Math.round(120 - 80 * s), 20];
  }
}

function makeGradientCanvas(count, maxCount) {
  const t = Math.min(count / maxCount, 1);
  const radius = Math.round(Math.min(15 + count * 0.7, 30));
  const size = (radius + 3) * 2;
  const canvas = document.createElement('canvas');
  canvas.width = size;
  canvas.height = size;
  const ctx = canvas.getContext('2d');
  const cx = size / 2;
  const cy = size / 2;

  const [r, g, b] = heatColor(t);
  const grad = ctx.createRadialGradient(cx - radius * 0.25, cy - radius * 0.25, 0, cx, cy, radius);
  grad.addColorStop(0, `rgba(${Math.min(r + 60, 255)}, ${Math.min(g + 50, 255)}, ${Math.min(b + 30, 255)}, 0.95)`);
  grad.addColorStop(0.6, `rgba(${r}, ${g}, ${b}, 0.90)`);
  grad.addColorStop(1, `rgba(${Math.max(r - 40, 0)}, ${Math.max(g - 40, 0)}, ${Math.max(b - 10, 0)}, 0.80)`);

  ctx.beginPath();
  ctx.arc(cx, cy, radius, 0, Math.PI * 2);
  ctx.fillStyle = grad;
  ctx.fill();
  ctx.strokeStyle = 'rgba(255,255,255,0.85)';
  ctx.lineWidth = 2;
  ctx.stroke();

  return canvas;
}

export default class extends Controller {
  static values = { projects: Array }

  async connect() {
    const validProjects = this.projectsValue.filter(p => p.lat != null && p.lon != null);

    let centroidLookup = {};
    try {
      const resp = await fetch('/centroids.json');
      const data = await resp.json();
      data.forEach(c => {
        centroidLookup[c.name.toLowerCase()] = { lat: c.latitude, lon: c.longitude };
      });
    } catch (e) {
      console.warn('Could not load centroids.json', e);
    }

    const dotFeatures = validProjects.map(p =>
      new Feature({
        geometry: new Point(fromLonLat([p.lon, p.lat])),
        project: p
      })
    );

    const dotLayer = new VectorLayer({
      source: new VectorSource({ features: dotFeatures }),
      style: new Style({
        image: new Circle({
          radius: 6,
          fill: new Fill({ color: 'rgba(66, 133, 244, 0.9)' }),
          stroke: new Stroke({ color: '#fff', width: 1.5 })
        })
      })
    });

    const countryMap = {};
    validProjects.forEach(p => {
      const key = p.country || 'Unknown';
      if (!countryMap[key]) countryMap[key] = { fallbackLat: 0, fallbackLon: 0, count: 0 };
      countryMap[key].fallbackLat += p.lat;
      countryMap[key].fallbackLon += p.lon;
      countryMap[key].count += 1;
    });

    const maxCount = Math.max(...Object.values(countryMap).map(d => d.count), 1);

    const countryFeatures = Object.entries(countryMap).map(([country, data]) => {
      const centroid = centroidLookup[country.toLowerCase()];
      const lat = centroid ? centroid.lat : data.fallbackLat / data.count;
      const lon = centroid ? centroid.lon : data.fallbackLon / data.count;
      return new Feature({
        geometry: new Point(fromLonLat([lon, lat])),
        country,
        count: data.count
      });
    });

    const countryLayer = new VectorLayer({
      source: new VectorSource({ features: countryFeatures }),
      style: (feature) => {
        const count = feature.get('count');
        const canvas = makeGradientCanvas(count, maxCount);
        const radius = Math.round(Math.min(15 + count * 0.7, 30));
        return new Style({
          image: new Icon({
            img: canvas,
            imgSize: [canvas.width, canvas.height],
            opacity: 1
          }),
          text: new Text({
            text: String(count),
            fill: new Fill({ color: '#fff' }),
            font: `bold ${radius > 18 ? 14 : 11}px sans-serif`,
            stroke: new Stroke({ color: 'rgba(0,0,0,0.25)', width: 2 })
          })
        });
      }
    });

    this.map = new Map({
      target: this.element,
      layers: [
        new TileLayer({ source: new OSM({ attributions: [] }) }),
        dotLayer,
        countryLayer
      ],
      view: new View({
        center: fromLonLat([118.0, -2.5]),
        zoom: 5
      })
    });

    const ro = new ResizeObserver(() => this.map.updateSize());
    ro.observe(this.element);
  }
}