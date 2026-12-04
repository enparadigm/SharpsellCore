// USed in commewiz to convert applink blobs to data URLs.
//  Loaded by script src from the applink iframe. Reads window.__sharpsellBlobUrl
// and writes a data URL onto the parent. No inline script, so script-src
// 'self' can allow it. The iframe still needs connect-src blob: to fetch.
(function () {
  function done(result) {
    try {
      window.parent.__sharpsellApplinkBlobResult = result || '';
    } catch (e) {
      console.error('Sharpsell blob convert callback', e);
    }
  }

  function convertApplinkBlob() {
    var blobUrl = window.__sharpsellBlobUrl;
    if (!blobUrl) {
      done('');
      return;
    }

    fetch(blobUrl)
      .then(function (response) {
        return response.blob();
      })
      .then(function (blob) {
        var reader = new FileReader();
        reader.onloadend = function () {
          if (!reader.result) {
            console.error('Sharpsell blob convert empty result');
            done('');
            return;
          }
          done(reader.result);
        };
        reader.onerror = function () {
          console.error('Sharpsell blob convert reader error');
          done('');
        };
        reader.readAsDataURL(blob);
      })
      .catch(function (e) {
        console.error('Sharpsell blob convert fetch failed', e);
        done('');
      });
  }

  window.__sharpsellConvertApplinkBlob = convertApplinkBlob;
  convertApplinkBlob();
})();
