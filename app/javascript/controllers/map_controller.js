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
        const radius = Math.round(Math.min(15 + count * 0.7, 30));
        const size = (radius + 4) * 2;
        return new Style({
          image: new Icon({
            src: '/country_projects.svg',
            width: size,
            height: size
          }),
          text: new Text({
            text: String(count),
            fill: new Fill({ color: '#fff' }),
            font: `bold ${radius > 18 ? 14 : 11}px sans-serif`,
            stroke: new Stroke({ color: 'rgba(0,0,0,0.3)', width: 2 })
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