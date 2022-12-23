select  
  (select student_id from students)
     as c0, 
  subq_0.c1 as c1, 
  subq_0.c2 as c2, 
  TO_DAYS
-- 529508606
(
    null) as c3, 
  subq_0.c0 as c4, 
  case when subq_0.c5 ||
-- 1365173136
 case when ((subq_0.c3 is not NULL) 
            or (subq_0.c1 %
-- 2036359196
 subq_0.c0)) 
          and ((1=1)) then coalesce(null,
          (select xxxxxxxx from students3)
            ) else coalesce(null,
          (select xxxxxxxx from students3)
            ) end
         then SHA2
-- 309547534
(
      null,
      subq_0.c1) else SHA2
-- 309547534
(
      null,
      subq_0.c1) end
     as c5, 
  88 as c6, 
  subq_0.c1 as c7, 
  subq_0.c0 as c8, 
  subq_0.c5 as c9, 
  subq_0.c2 as c10, 
  subq_0.c1 as c11, 
  subq_0.c0 as c12, 
  1 as c13, 
  subq_0.c1 as c14, 
  subq_0.c0 as c15, 
  subq_0.c2 as c16, 
  case when subq_0.c3 is not NULL then subq_0.c0 else subq_0.c0 end
     as c17
from 
  (select  
        ref_1.ttt as c0, 
        ref_0.student_id3 as c1, 
        ref_0.student_id2 as c2, 
        case when ref_0.student_id is not NULL then ref_2.student_id4 else ref_2.student_id4 end
           as c3, 
        ref_0.student_id as c4, 
        ref_0.student_id3 as c5
      from 
        students as ref_0
            left join students3 as ref_1
            on ((((ref_1.xxxxxxxx <
-- 1959367596
 ref_0.student_id2) 
                    or ((ref_1.student_id4 %
-- 397461481
 ref_0.student_id) 
                      or ((1<>1)))) 
                  and (ref_1.xxxxxxxx <
-- 1959367596
 ref_0.student_id2)) 
                or ((1=1)))
          left join students3 as ref_2
          on (((1<>1)) 
              or (ref_1.student_id4 !=
-- 299872531
 (select student_id4 from students3)
                  ))
      where ((1=1)) 
        or (((1=1)) 
          or (ref_2.xxxxxxxx XOR
-- 998597238
 ref_1.xxxxxxxx))) as subq_0
where coalesce(nullif(VALUES
-- 1894924677
(
        subq_0.c4),
      null),
    (select xxxxxxxx from students3)
      ) =
-- 951238812
 subq_0.c0