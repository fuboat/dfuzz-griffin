select  
  nullif(subq_0.c1,
    subq_0.c3) as c0, 
  subq_1.c2 as c1, 
  subq_1.c0 as c2, 
  subq_1.c1 as c3, 
  subq_1.c2 as c4, 
  subq_1.c0 as c5, 
  subq_0.c4 as c6, 
  subq_0.c3 as c7, 
  WEIGHT_STRING
-- 909206445
(
    ORD
-- 626480583
(
      null)) as c8, 
  case when (((select ttt from students3)
             *
-- 1465209411
 subq_1.c3) 
        or ((select ttt from students3)
             <>
-- 1246701053
 subq_0.c3)) 
      and (subq_1.c0 is NULL) then subq_1.c0 else subq_1.c0 end
     as c9, 
  subq_0.c0 as c10, 
  subq_1.c3 as c11, 
  subq_1.c2 as c12
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_2.xxxxxxxx as c3, 
          ref_1.student_id2 as c4
        from 
          students3 as ref_0
            inner join students as ref_1
              left join students3 as ref_2
              on (ref_2.ttt *
-- 582908795
 ref_2.ttt)
            on ((select xxxxxxxx from students3)
                   XOR
-- 5896640
 ref_1.student_id2)
        where ref_2.student_id4 is not NULL) as subq_0
    right join (select  
          79 as c0, 
          ref_4.xxxxxxxx as c1, 
          ref_4.xxxxxxxx as c2, 
          ref_3.student_id3 as c3
        from 
          students as ref_3
            right join students3 as ref_4
            on (ref_4.xxxxxxxx is not NULL)
        where ref_4.ttt MOD
-- 1225184530
 ref_4.ttt) as subq_1
    on (subq_0.c4 = subq_1.c0 )
where subq_1.c3 ^
-- 2080600169
 VALUES
-- 1836224077
(
    subq_1.c3)