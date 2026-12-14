<?php ob_start(); ?>
<form id="form-action" action="/" method="get">
  <label for="recherche">Rechercher</label>
  <input type="text" placeholder="1234 TAA" name="q" id="recherche">
  <button type="submit">Rechercher</button>
</form>
<h1>Liste des motos</h1>
<table>
<thead>
<tr><th>#</th><th>Immatriculation</th><th>Versement minimum</th></tr>
<?php foreach ($motos as $m): ?>
</thead>
<tbody id="resultats">
<tr>
  <td><?= $m['id'] ?></td>
  <td><?= htmlspecialchars($m['immatriculation']) ?></td>
  <td><?= number_format((float) $m['versement_minimum'], 0, ',', ' ') ?> Ar</td>
</tr>
<?php endforeach; ?>
</tbody>
</table>
<?php $content = ob_get_clean(); include __DIR__ . '/layout.php'; ?>
<script>
  const form = document.getElementById("form-action");
  const recherche = document.getElementById("recherche");
  const tbody = document.getElementById("resultats");

  function afficher(motos){
    tbody.innerHTML = "";
    if(motos.length === 0){
      const tr = document.createElement("tr");
      const td = document.createElement("td");
      td.textContent = 'Aucun moto trouve';
      tr.appendChild(td);
      tbody.appendChild(tr);
      return;
    }
    
    motos.forEach(m => {
      let data = [m[id],m[immatriculation],m[versement_minimum]];
      
    });
  }

  async function rechercher(){
    let searchValue = recherche.value;
    try {
        let response = await fetch("/?ajax=1&q="+encodeURIComponent(searchValue.trim()));
        let resJson = response.json;
        afficher(resJson);
    } catch (error) {
      alert("la recherche a echoue");
    }
  }

  form.addEventListener("submit",rechercher);
</script>