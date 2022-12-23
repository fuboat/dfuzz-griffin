select  
  (select student_id4 from students3)
     as c0, 
  (select student_id from students)
     as c1, 
  ref_3.student_id4 as c2, 
  ref_3.xxxxxxxx as c3, 
  nullif(DATE_FORMAT
-- 222316576
(
      ref_4.ttt,
      (select xxxxxxxx from students3)
        ),
    ref_2.ttt) as c4, 
  case when (ref_2.xxxxxxxx OR
-- 1171538404
 ref_3.ttt) 
      and (((ref_0.ttt >
-- 1743820514
 subq_0.c2) 
          or (ref_3.ttt XOR
-- 587044853
 (select student_id from students)
              )) 
        or (ref_2.student_id4 !=
-- 1945486840
 subq_0.c2)) then ref_3.ttt else ref_3.ttt end
     as c5, 
  nullif(ref_3.xxxxxxxx,
    (select xxxxxxxx from students3)
      ) as c6, 
  subq_0.c1 as c7, 
  subq_0.c1 as c8, 
  ref_2.student_id4 as c9, 
  ref_4.ttt as c10, 
  ref_3.student_id4 as c11, 
  ref_3.xxxxxxxx as c12, 
  ref_4.student_id4 as c13
from 
  students3 as ref_0
    left join (select  
            ref_1.student_id2 as c0, 
            ref_1.student_id3 as c1, 
            ref_1.student_id3 as c2
          from 
            students as ref_1
          where (1=1)) as subq_0
      left join students3 as ref_2
        left join students3 as ref_3
          inner join students3 as ref_4
          on ((select ttt from students3)
                 is NULL)
        on (ref_4.xxxxxxxx <>
-- 550830772
 ref_2.student_id4)
      on (ref_3.xxxxxxxx !=
-- 2110494118
 ref_4.ttt)
    on (subq_0.c1 AND
-- 2063622358
 ref_4.xxxxxxxx)
where (((ref_3.xxxxxxxx %
-- 318803708
 case when (ref_4.ttt <>
-- 1912310647
 ref_0.xxxxxxxx) 
            and ((subq_0.c0 >=
-- 1944209701
 subq_0.c0) 
              and (subq_0.c1 /
-- 1565893966
 ref_0.ttt)) then ref_2.ttt else ref_2.ttt end
          ) 
      and (((1=1)) 
        or (ref_3.ttt /
-- 1971428778
 subq_0.c0))) 
    or (VALUES
-- 110384759
(
        ref_4.ttt) &&
-- 1590674589
 ref_4.ttt)) 
  and (((case when (ref_0.ttt LIKE
-- 1835308596
 ref_3.ttt) 
            or ((subq_0.c2 is not NULL) 
              or ((subq_0.c0 is NULL) 
                or ((select student_id from students)
                     LIKE
-- 1445450514
 ref_2.ttt))) then subq_0.c1 else subq_0.c1 end
           !=
-- 460933
 ref_4.xxxxxxxx) 
      and ((((ref_2.student_id4 is not NULL) 
            and (ref_3.xxxxxxxx OR
-- 1258128816
 ref_4.xxxxxxxx)) 
          and (ref_2.student_id4 is NULL)) 
        or (((select student_id from students)
               is NULL) 
          and ((ref_3.xxxxxxxx &
-- 1014640621
 subq_0.c2) 
            and (subq_0.c1 is NULL))))) 
    or ((1<>1)))