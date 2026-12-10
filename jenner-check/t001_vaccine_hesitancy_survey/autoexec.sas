options obs=100; /* cap input rows for the captured run */

/* stand-in for the survey table "all" that the script reads (the upstream
   workbook import is not part of the repo); 2 countries x 50 respondents */
data all;
  length country $12 Age_Groups $6 Education $45 q30 $70 q18 $3 q1920 $4 q24 $3 q25 $3
         q21rec $12 q22rec $12 q28rec $6 q23rec $80;
  do ci = 1 to 2;
    country = scan('Brazil Canada', ci);
    do j = 1 to 50;
      k = (ci-1)*50 + j;
      WEIGHTS = 0.6 + mod(k*7, 10)/10;
      q27 = 18 + mod(k*11, 50);
      Age_Groups = ifc(q27 < 30, '18-29', ifc(q27 < 60, '30-59', '60+'));
      q28 = 1 + mod(k, 2);
      q28rec = ifc(q28 = 1, 'Female', 'Male');
      Education = ifc(mod(k*5, 3) = 0, 'No University Degree', 'University Degree');
      q30 = ifc(mod(k*3, 4) = 0, 'Yes, my monthly income is more than Countries Median Income', 'Yes, my monthly income is less than Countries Median Income');
      q18 = ifc(mod(k*13, 5) < 2, 'Yes', 'No');
      q19 = 1 + mod(k*3, 3);
      q20 = 1 + mod(k*5, 3);
      q21 = 1 + mod(k*7, 3);
      q22 = 1 + mod(k*2, 3);
      q1920 = ifc(q19 + q20 > 4, 'Some', 'None');
      q21rec = ifc(q21 = 3, 'Often', 'Rarely/Some');
      q22rec = ifc(q22 = 3, 'Often', 'Rarely/Some');
      q24 = ifc(mod(k*17, 4) = 0, 'Yes', 'No');
      q25 = ifc(mod(k*19, 5) = 0, 'Yes', 'No');
      q23 = 1 + mod(k, 4);
      q7 = 1 + (mod(k*7, 4) = 0);
      q8 = 1 + mod(k*3, 5);
      q9 = 1 + mod(k*5, 7);
      q10 = 1 + mod(k*3, 5);
      q11 = 1 + mod(k*7, 5);
      q12 = 1 + mod(k*5, 5);
      q13 = 1 + mod(k*11, 5);
      q14 = 1 + mod(k*13, 5);
      q15 = 1 + mod(k*17, 5);
      q16 = 1 + mod(k*19, 5);
      q17 = 1 + mod(k*23, 5);
      q2rec = 1 + mod(k*3, 5);
      q4rec = 1 + mod(k*7, 5);
      q6rec = 1 + mod(k*11, 5);
      q782 = (mod(floor(k*k/7) + k, 5) < 3);
      q23rec = choosec(q23, 'Physician', 'Nurse', 'Community Health Worker', 'Other healthcare worker');
      output;
    end;
  end;
  drop ci j k;
run;
