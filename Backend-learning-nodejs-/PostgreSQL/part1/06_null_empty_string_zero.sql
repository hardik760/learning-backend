 -- null - unknown/missing val
  -- empty string - knwo string val but it contains no characters 
  -- zero - actual numeric value of 0


  DROP TABLE IF EXISTS basics.value_examples;


  CREATE TABLE basics.value_examples (

    id SERIAL PRIMARY KEY,
    nickname TEXT,
    bio TEXT,
    score INT

  );

  INSERT INTO basics.value_examples (nickname,bio,score)
  VALUES
   (null,'learning postgreSQL',10),
   ('','empty nick name',20),
   ('hardik','',0),
   ('john',null,null);


--    SELECT * FROM basics.value_examples;

    -- SELECT * FROM basics.value_examples WHERE nickname IS NULL;


--  SELECT * FROM basics.value_examples WHERE nickname IS empty;



SELECT *
FROM basics.value_examples
WHERE nickname = '';