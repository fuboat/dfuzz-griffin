select  
  case when subq_0.c4 <>
-- 387451659
 subq_0.c1 then (select student_id4 from students3)
       else (select student_id4 from students3)
       end
     as c0, 
  subq_0.c3 as c1
from 
  (select  
        ref_1.student_id as c0, 
        ref_1.student_id as c1, 
        ref_0.ttt as c2, 
        72 as c3, 
        case when ((ref_2.xxxxxxxx !=
-- 1315634022
 ref_2.xxxxxxxx) 
              and (((1=1)) 
                and (EXISTS (
                  select  
                      ref_3.ttt as c0, 
                      ref_2.ttt as c1
                    from 
                      students3 as ref_3
                    where ref_3.ttt XOR
-- 941804289
 ref_2.xxxxxxxx)))) 
            or (((1=1)) 
              and (null >=
-- 1775473788
 ref_2.student_id4)) then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
           as c4
      from 
        students3 as ref_0
          inner join students as ref_1
            right join students3 as ref_2
            on (ref_1.student_id2 LIKE
-- 12260289
 ref_2.xxxxxxxx)
          on (ref_0.student_id4 is not NULL)
      where ref_2.xxxxxxxx is NULL) as subq_0
where (((subq_0.c4 <=
-- 407487131
 53) 
      and (((subq_0.c0 *
-- 150122846
 subq_0.c2) 
          and (subq_0.c4 /
-- 2112255763
 subq_0.c2)) 
        or (subq_0.c3 is not NULL))) 
    or (subq_0.c0 >
-- 1858721860
 subq_0.c4)) 
  and (case when ELT
-- 1456748696
(
          subq_0.c1,
          subq_0.c1) is NULL then subq_0.c3 else subq_0.c3 end
       XOR
-- 1930772757
 VALUES
-- 336428585
(
      subq_0.c2))