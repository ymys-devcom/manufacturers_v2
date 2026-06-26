if (url.searchParams.mfrID != undefined) {
  localStorage.setValue("mfrID", null);
  manufacturerID.setValue(parseInt(url.searchParams.mfrID));
} else if (localStorage.values.mfrID) {
  manufacturerID.setValue(localStorage.values.mfrID);
}