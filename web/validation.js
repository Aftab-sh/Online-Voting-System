// Candidate Name Validation (Only Characters, Min 4 letters)
function cname() {
    var x = document.getElementById('t1').value.trim();
    var y = /^[A-Za-z ]+$/;   // Only letters & spaces, at least 4 chars
    if (y.test(x)&&x.lenght(4)) {
        return true;
    } else {
        document.getElementById('s1').innerHTML = "Name must contain only letters (min 4 characters)";
        return false;
    }
}

// Party Name Validation (Only Characters, Min 4 letters)
function pname() {
    var x = document.getElementById('t2').value.trim();
    var y = /^[A-Za-z ]+$/;   // Only letters & spaces, at least 4 chars
    if (y.test(x) && x.lenght(4)) {
        return true;
    } else {
        document.getElementById('s2').innerHTML = "Party name must contain only letters (min 4 characters)";
        return false;
    }
}

// Age Validation (must be number and >=18)
function age() {
    var x = document.getElementById('t3').value.trim();
    if (!isNaN(x) && parseInt(x) >= 18) {
        return true;
    } else {
        document.getElementById('s3').innerHTML = "Age must be a number (18 or above)";
        return false;
    }
}

// Gender Validation (must be selected)
function gender() {
    var genderOptions = document.getElementsByName('x');
    for (var i = 0; i < genderOptions.length; i++) {
        if (genderOptions[i].checked) {
            return true;
        }
    }
    document.getElementById('s4').innerHTML = "Please select gender";
    return false;
}

function phone() {
    var x = document.getElementById('t4').value.trim();
    var regex = /^[0-9]{10}$/;
    if (regex.test(x)) {
        return true;
    } else {
        document.getElementById('s5').innerHTML = "Phone must be 10 digits";
        return false;
    }
}

function email() {
    var x = document.getElementById('t5').value.trim();
    var y =/^\w{3,30}\@gmail\.(\w{3}|\w{2}\.\w{2})$/;
    if (y.test(x)) {
        return true;
    } else {
        document.getElementById('s6').innerHTML = "Invalid Email format";
        return false;
    }
}


function password() {
    var x = document.getElementById('t6').value.trim();
    if (x.length >= 6) {
        return true;
    } else {
        document.getElementById('s7').innerHTML = "Password must be at least 6 characters";
        return false;
    }
}


function demo() {
  
    document.getElementById('s1').innerHTML = "";
    document.getElementById('s2').innerHTML = "";
    document.getElementById('s3').innerHTML = "";
    document.getElementById('s4').innerHTML = "";
    document.getElementById('s5').innerHTML = "";
    document.getElementById('s6').innerHTML = "";
    document.getElementById('s7').innerHTML = "";

    if (cname() && pname() && age() && gender() && phone() && email() && password()) {
        document.forms["form1"].submit();
    }
}
