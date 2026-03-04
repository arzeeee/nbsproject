import { Controller } from "@hotwired/stimulus"
import Map from 'ol/Map';
import View from 'ol/View';
import TileLayer from 'ol/layer/Tile';
import OSM from 'ol/source/OSM';
import { fromLonLat } from 'ol/proj';
import VectorLayer from 'ol/layer/Vector';
import VectorSource from 'ol/source/Vector';
import Feature from 'ol/Feature';
import Point from 'ol/geom/Point';
import { Style, Circle, Fill, Stroke } from 'ol/style';

export default class extends Controller {
  static values = { projects: Array }

  connect() {
    const vectorSource = new VectorSource();

    this.projectsValue.forEach((project) => {
      const feature = new Feature({
        geometry: new Point(fromLonLat([project.lon, project.lat])),
        name: project.name
      });
      vectorSource.addFeature(feature);
    });

    this.map = new Map({
      target: this.element,
      layers: [
        new TileLayer({ source: new OSM() }),
        new VectorLayer({
          source: vectorSource,
          style: new Style({
            image: new Circle({
              radius: 7,
              fill: new Fill({ color: '#10b981' }),
              stroke: new Stroke({ color: '#fff', width: 2 })
            })
          })
        })
      ],
      view: new View({
        center: fromLonLat([118.0, -2.5]),
        zoom: 5
      })
    });
  }
}