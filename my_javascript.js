// Sends Email  
function validateForm() {
    //Variables
    var emailSubject = document.getElementById("emailSubject").value;
    var emailBody = document.getElementById("emailBody").value;
    // Sets up code to send with relevant Email Address  
    var url = "mailto:240153885@aston.ac.uk?";

    //Checking
    console.log(emailSubject);
    console.log(emailBody);
    
    // Checks that there is a Subject and Body for the Email 
    if (emailSubject && emailBody) {
        // Adds the subject data to arguments  
        url += "subject="+encodeURIComponent(emailSubject);

        // Checks the Date&Time is Valid  
        url=checkDate(emailSubject, emailBody, url);
        
        // Sees how to user wants to be contacted 
        if (url) {
            url = findContact(url);
        }
       
        // Returns url to be sent  
        if (url) {
            document.location = url;
        }
    } else {
        alert("Please fill in both the subject and the body of the email.");
    }
}

function findContact(link) { 
    /* If email is not valid or there are no contacts 
        --> Return nothing and alert the issue */
    
    // Gets Phone Number  
    var pNumber = document.getElementById("pNumber").value;
    // Gets Emails  
    var email = document.getElementById("email").value;
    var confirmEmail = document.getElementById("confirmEmail").value;

    // Checks there is an email Or phone number -- user can be contacted  
    if (pNumber || email) {
        // Checks if an email has been inputted  
        if (email) {
            //Checks if the inputted email is valid
            if(checkEmail(email, confirmEmail)){
                link += "%0AEmail: " + encodeURIComponent(email);
            } else {
                return null;
            }
        }
        // Checks if there is a phone number  
        if (pNumber) {
            link +="%0APhone Number: " + encodeURIComponent(pNumber);
        }
        return link;

    } else {
        // No Phone Num or Email has been Inputted  
        alert("No Phone Number or Email has been inputted!");
        return null;
    }
}

function checkEmail(e, ce) {
    // Checks the Inputs are the same  
    if (e === ce) {
        // Emails are the same  
        // Checks the email originates from aston uni  
        if (e.includes("@aston.ac.uk")) {
            return true;
        } else {
            alert("The Email address must end in @aston.ac.uk");
            return false;
        }
    } else {
        // Emails are not valid  
        alert("The inputted Emails are not the same. Please check again");
        return false;        
    }
}

function checkDate(sub, bod, link) {
    //Variables
    let time = document.getElementById("appTime").value;
    var inputTime = new Date(time);
    var currentTime = new Date();
    //Checks
    console.log(time);
    console.log(inputTime);
    console.log(currentTime);
    console.log(inputTime.toLocaleString());
    console.log(inputTime.toLocaleString("en-GB", { timeZone: "UTC" }));

    //Sees if the user wants to make a Booking
    if (sub.includes("booking") || sub.includes("appointment") ||
        sub.includes("Booking") || sub.includes("Appointment")) {
        //Checks the user has inputted their desired time
        if (time) {
            let checkTime = new Date(time); //Necessary so the appointment time isn't overwritten to 00:00
            //Checks that the appointment is in the future
            if(checkTime.setHours(0,0,0,0) >= currentTime.setHours(0,0,0,0)) {
                console.log(inputTime);
                link += "&body=Appointment Time: "+ inputTime.toLocaleString("en-GB", { timeZone: "UTC" })
                 +"%0A%0A"+encodeURIComponent(bod)+"%0A";
            } else {
                alert("Date booking time must be in the future");
                link = null;
            }

        } else {
            alert("Must input a booking time");
            link = null;
        }
    } else {
        link += "&body="+encodeURIComponent(bod)+"%0A";
    }

    //Returns updated url
    return link;
}
 