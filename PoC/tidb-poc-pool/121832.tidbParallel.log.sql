select  
  subq_0.c0 as c0
from 
  (select  
        ref_1.student_id2 as c0, 
        ref_1.student_id3 as c1, 
        ref_0.student_id2 as c2
      from 
        students as ref_0
          inner join students as ref_1
            right join students3 as ref_2
            on (ref_1.student_id2 *
-- 1936526797
 ref_2.ttt)
          on (ref_1.student_id2 is NULL)
      where ref_2.xxxxxxxx is NULL) as subq_0
where ((select ttt from students3)
       <=
-- 838293456
 nullif(ADDDATE
-- 684953421
(
        null,
        coalesce(null,
          (select ttt from students3)
            )),
      null)) 
  or ((coalesce(COS
-- 409930651
(
          null),
        VALUES
-- 1035788611
(
          subq_0.c0)) !=
-- 2114060442
 (select xxxxxxxx from students3)
        ) 
    or (case when subq_0.c2 <>
-- 443916314
 STRCMP
-- 1741244017
(
            subq_0.c2,
            (select xxxxxxxx from students3)
              ) then JSON_LENGTH
-- 1898429150
(
          (select xxxxxxxx from students3)
            ,
          nullif(null,
            null)) else JSON_LENGTH
-- 1898429150
(
          (select xxxxxxxx from students3)
            ,
          nullif(null,
            null)) end
         |
-- 314219929
 subq_0.c1))