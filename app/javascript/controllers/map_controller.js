import { Controller } from "@hotwired/stimulus"
import Map from 'ol/Map';
import View from 'ol/View';
import TileLayer from 'ol/layer/Tile';
import OSM from 'ol/source/OSM';
import { fromLonLat } from 'ol/proj';

export default class extends Controller {
  static values = { projects: Array }

  connect() {
    // Inisialisasi map
    this.map = new Map({
      target: this.element,
      layers: [
        new TileLayer({
          source: new OSM({
            attributions: []
          })
        })
      ],
      view: new View({
        center: fromLonLat([118.0, -2.5]),
        zoom: 5
      })
    });

    const ro = new ResizeObserver(() => {
      this.map.updateSize();
    });
    ro.observe(this.element);
  }
}