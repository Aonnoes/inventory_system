/* ---------------------
   HELPER: LOAD TABLE
---------------------- */
function load() {
  fetch("backend.php?action=fetch")
    .then((r) => r.json())
    .then((data) => {
      let html = "";
      data.forEach((p) => {
        html += `
            <tr id="row-${p.id}">
                <td>${p.id}</td>
                <td contenteditable="true" id="name-${p.id}">${p.name}</td>
                <td contenteditable="true" id="qty-${p.id}">${p.quantity}</td>
                <td contenteditable="true" id="price-${p.id}">${p.price}</td>
                <td>
                    <button onclick="update(${p.id})">Save</button>
                    <button onclick="del(${p.id})">Delete</button>
                    <button onclick="highlight(${p.id})">Highlight</button>
                    <button onclick="duplicate(${p.id})">Duplicate</button>
                </td>
            </tr>`;
      });
      document.getElementById("data").innerHTML = html;
    });
}

/* ---------------------
   ADD PRODUCT
---------------------- */
function add() {
  let nameVal = document.getElementById("name").value.trim();
  let qtyVal = document.getElementById("qty").value;
  let priceVal = document.getElementById("price").value;
  let spoilVal = document.getElementById("spoil").value;
  let categoryVal = document.getElementById("category").value;
  let supplierVal = document.getElementById("supplier").value;

  if (!nameVal) {
    alert("Name is required");
    return;
  }

  fetch("backend.php?action=add", {
    method: "POST",
    body: JSON.stringify({
      name: nameVal,
      qty: qtyVal,
      price: priceVal,
      spoil: spoilVal,
      category: categoryVal,
      supplier: supplierVal,
    }),
  }).then(() => {
    // Clear inputs
    document.getElementById("name").value = "";
    document.getElementById("qty").value = "";
    document.getElementById("price").value = "";
    document.getElementById("spoil").value = "";
    load();
  });
}

/* ---------------------
   DELETE PRODUCT
---------------------- */
function del(id) {
  fetch("backend.php?action=delete", {
    method: "POST",
    body: JSON.stringify({ id }),
  }).then(load);
}

/* ---------------------
   UPDATE PRODUCT
---------------------- */
function update(id) {
  let nameVal = document.getElementById(`name-${id}`).innerText.trim();
  let qtyVal = document.getElementById(`qty-${id}`).innerText;
  let priceVal = document.getElementById(`price-${id}`).innerText;

  if (!nameVal) {
    alert("Name cannot be empty");
    return;
  }

  fetch("backend.php?action=edit", {
    method: "POST",
    body: JSON.stringify({
      id: id,
      name: nameVal,
      qty: qtyVal,
      price: priceVal,
    }),
  }).then(load);
}

/* ---------------------
   HIGHLIGHT ROW
---------------------- */
function highlight(id) {
  document
    .querySelectorAll("tr")
    .forEach((r) => r.classList.remove("highlight"));
  document.getElementById(`row-${id}`).classList.add("highlight");
}

/* ---------------------
   DUPLICATE ITEM
---------------------- */
function duplicate(id) {
  let nameVal = document.getElementById(`name-${id}`).innerText;
  let qtyVal = document.getElementById(`qty-${id}`).innerText;
  let priceVal = document.getElementById(`price-${id}`).innerText;

  fetch("backend.php?action=add", {
    method: "POST",
    body: JSON.stringify({
      name: nameVal + "_copy",
      qty: qtyVal,
      price: priceVal,
      spoil: 0.1,
      category: 1,
      supplier: 1,
    }),
  }).then(load);
}

/* ---------------------
   COMPUTE PROLOG
---------------------- */
function compute() {
  fetch("backend.php?action=compute")
    .then((r) => r.text())
    .then((d) => (document.getElementById("output").innerHTML = d));
}

/* INITIAL LOAD */
load();
