function signup() {
  const email = document.getElementById('email').value;
  const username = document.getElementById('username').value;
  const password = document.getElementById('password').value;
  if (email === '' || username === '' || password === '') {
    alert('Please fill all fields!')
    throw new Error('email, username, password cannot be empty')
  }

  fetch('http://localhost:3000/signup', {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
    },
    body: JSON.stringify({ email, username, password }),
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
        alert('Sign up successful. Redirecting to login page.');

        window.location.href = 'login.html';
      } else {
        alert('Sign up failed. Please try again.');
      }
    })
    .catch((error) => {
      console.error('There was a problem with the fetch operation:', error);
      alert('An error occurred. Please try again later.');
    });
}
