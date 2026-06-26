isLoading.setValue(true);
query_manufacturer_addupdate.trigger({
  onSuccess: function (data) {
    console.log(data);
    query_manufacturers.trigger();
    if (manufacturerID.value == null) {
      const newID = data.ManufacturerID[0];
      if (newID > 0) {
        manufacturerID.setValue(newID);
      }
    }
    isLoading.setValue(false);
  }
});
