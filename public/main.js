function signup() {
  const nam = document.getElementById('nam').value;
  const nam_khanevadegi = document.getElementById('nam_khanevadegi').value;
  const nam_pedar = document.getElementById('nam_pedar').value;
  const code_meli = document.getElementById('code_meli').value;
  const shomare_shenasname_id = document.getElementById(
    'shomare_shenasname_id'
  ).value;
  const mahal_sodor_shenasname_id = document.getElementById(
    'mahal_sodor_shenasname_id'
  ).value;
  const jensiat = document.getElementById('jensiat').value;
  const tarikh_tavalod = document.getElementById('tarikh_tavalod').value;
  const code_karshenasi = document.getElementById('code_karshenasi').value;
  const code_emtehani = document.getElementById('code_emtehani').value;
  const code_posti = document.getElementById('code_posti').value;
  const shomare_hamrah = document.getElementById('shomare_hamrah').value;
  const shomare_sabet = document.getElementById('shomare_sabet').value;
  const email = document.getElementById('email').value;

  fetch('http://localhost:3000/submit', {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
    },
    body: JSON.stringify({
      nam,
      nam_khanevadegi,
      nam_pedar,
      code_meli,
      shomare_shenasname_id,
      mahal_sodor_shenasname_id,
      jensiat,
      tarikh_tavalod,
      code_karshenasi,
      code_emtehani,
      code_posti,
      shomare_hamrah,
      shomare_sabet,
      email,
    }),
  })
    .then((response) => {
      if (!response.ok) {
        throw new Error('Network response was not ok');
      }
      return response.json();
    })
    .then((data) => {
      console.log(data);

      if (data.success) {
        alert('Sign up successful. Redirecting...');

        window.location.href = 'final.html';
      } else {
        alert('Sign up failed. Please try again.');
      }
    })
    .catch((error) => {
      console.error('There was a problem with the fetch operation:', error);
      alert('An error occurred. Please try again later.');
    });
}
