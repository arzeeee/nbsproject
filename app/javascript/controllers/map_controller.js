import { Controller } from "@hotwired/stimulus"
import Map from 'ol/Map';
import View from 'ol/View';
import TileLayer from 'ol/layer/Tile';
import VectorLayer from 'ol/layer/Vector';
import VectorSource from 'ol/source/Vector';
import Cluster from 'ol/source/Cluster';
import OSM from 'ol/source/OSM';
import Feature from 'ol/Feature';
import Point from 'ol/geom/Point';
import { fromLonLat } from 'ol/proj';
import { Style, Fill, Stroke, Circle, Text } from 'ol/style';

export default class extends Controller {
  static values = { projects: Array }

  connect() {
    const features = this.projectsValue
      .filter(p => p.lat != null && p.lon != null)
      .map(p => new Feature({
        geometry: new Point(fromLonLat([p.lon, p.lat])),
        project: p
      }));

    const clusterSource = new Cluster({
      distance: 40,
      source: new VectorSource({ features })
    });

    const clusterLayer = new VectorLayer({
      source: clusterSource,
      style: (feature) => {
        const count = feature.get('features').length;
        const isCluster = count > 1;
        const radius = isCluster ? 20 : 8;

        const fill = isCluster
          ? new Fill({ color: 'rgba(210, 170, 60, 0.85)' })
          : new Fill({ color: 'rgba(66, 133, 244, 0.9)' });

        return new Style({
          image: new Circle({
            radius,
            fill,
            stroke: new Stroke({ color: '#fff', width: 2 })
          }),
          text: isCluster ? new Text({
            text: String(count),
            fill: new Fill({ color: '#fff' }),
            font: 'bold 12px sans-serif'
          }) : null
        });
      }
    });

    this.map = new Map({
      target: this.element,
      layers: [
        new TileLayer({
          source: new OSM({ attributions: [] })
        }),
        clusterLayer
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