select  
  ref_0.student_id3 as c0, 
  ref_4.ttt as c1, 
  ref_4.xxxxxxxx as c2, 
  ref_1.student_id2 as c3
from 
  students as ref_0
          inner join students as ref_1
          on (ref_0.student_id3 = ref_1.student_id )
        left join students as ref_2
        on (EXISTS (
            select  
                ref_0.student_id as c0, 
                ref_1.student_id as c1, 
                ref_3.student_id4 as c2, 
                ref_3.ttt as c3
              from 
                students3 as ref_3
              where (1=1)))
      inner join students3 as ref_4
      on ((1<>1))
    inner join (select  
            ref_5.xxxxxxxx as c0, 
            (select xxxxxxxx from students3)
               as c1, 
            83 as c2, 
            ref_5.xxxxxxxx as c3, 
            ref_5.student_id4 as c4
          from 
            students3 as ref_5
          where (1=1)) as subq_0
      inner join students as ref_6
        inner join students as ref_7
          right join students as ref_8
          on (ref_7.student_id2 = ref_8.student_id )
        on ((select ttt from students3)
               >=
-- 1995038466
 null)
      on (ref_8.student_id3 is not NULL)
    on (ref_8.student_id2 is not NULL)
where AES_DECRYPT
-- 1870161705
(
    JSON_LENGTH
-- 836850812
(
      VALUES
-- 1035788611
(
        subq_0.c3)),
    ref_4.ttt) MOD
-- 599509803
 (select ttt from students3)
    