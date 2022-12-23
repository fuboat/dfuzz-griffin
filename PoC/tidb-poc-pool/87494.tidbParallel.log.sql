select  
  subq_0.c14 as c0, 
  subq_0.c13 as c1, 
  case when (1=1) then case when subq_0.c1 LIKE
-- 239306466
 subq_0.c12 then encode
-- 417236053
(
        subq_0.c13,
        subq_0.c6) else encode
-- 417236053
(
        subq_0.c13,
        subq_0.c6) end
       else case when subq_0.c1 LIKE
-- 239306466
 subq_0.c12 then encode
-- 417236053
(
        subq_0.c13,
        subq_0.c6) else encode
-- 417236053
(
        subq_0.c13,
        subq_0.c6) end
       end
     as c2, 
  subq_0.c2 as c3, 
  subq_0.c4 as c4, 
  subq_0.c7 as c5, 
  case when subq_0.c8 is not NULL then subq_0.c4 else subq_0.c4 end
     as c6, 
  subq_0.c4 as c7, 
  39 as c8, 
  subq_0.c5 as c9, 
  nullif(subq_0.c6,
    subq_0.c5) as c10, 
  subq_0.c17 as c11
from 
  (select  
        (select xxxxxxxx from students3)
           as c0, 
        42 as c1, 
        ref_2.ttt as c2, 
        VALUES
-- 1034363341
(
          ref_1.ttt) as c3, 
        ref_2.student_id4 as c4, 
        ref_0.xxxxxxxx as c5, 
        ref_2.xxxxxxxx as c6, 
        ref_1.student_id4 as c7, 
        ref_1.xxxxxxxx as c8, 
        ref_1.ttt as c9, 
        ref_2.ttt as c10, 
        ref_0.xxxxxxxx as c11, 
        ref_2.ttt as c12, 
        36 as c13, 
        ref_2.student_id4 as c14, 
        ref_1.ttt as c15, 
        ref_2.xxxxxxxx as c16, 
        ref_1.ttt as c17, 
        ref_2.ttt as c18
      from 
        students3 as ref_0
          left join students3 as ref_1
            left join students3 as ref_2
            on (ref_1.ttt >
-- 1556658347
 ref_2.xxxxxxxx)
          on ((1<>1))
      where ref_0.student_id4 <>
-- 2059509848
 ref_1.ttt) as subq_0
where subq_0.c3 ||
-- 1861138496
 subq_0.c10