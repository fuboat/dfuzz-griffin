select  
  subq_0.c1 as c0, 
  subq_0.c3 as c1, 
  (select xxxxxxxx from students3)
     as c2, 
  subq_0.c6 as c3, 
  case when (1<>1) then subq_0.c0 else subq_0.c0 end
     as c4, 
  subq_0.c4 as c5, 
  subq_0.c2 as c6, 
  ADDTIME
-- 1312630443
(
    subq_0.c2,
    subq_0.c7) as c7, 
  subq_0.c3 as c8, 
  subq_0.c4 as c9, 
  JSON_ARRAY
-- 556939443
(
    subq_0.c7,
    (select xxxxxxxx from students3)
      ) as c10, 
  subq_0.c4 as c11, 
  case when subq_0.c7 %
-- 1632621729
 subq_0.c7 then 60 else 60 end
     as c12, 
  case when subq_0.c6 <=
-- 559412924
 subq_0.c4 then subq_0.c2 else subq_0.c2 end
     as c13, 
  subq_0.c3 as c14, 
  JSON_PRETTY
-- 1371935247
(
    case when subq_0.c5 is not NULL then subq_0.c2 else subq_0.c2 end
      ) as c15, 
  subq_0.c1 as c16, 
  case when subq_0.c0 is NULL then subq_0.c7 else subq_0.c7 end
     as c17, 
  TIME_FORMAT
-- 718152760
(
    subq_0.c6,
    subq_0.c5) as c18, 
  subq_0.c1 as c19, 
  57 as c20, 
  subq_0.c7 as c21, 
  subq_0.c0 as c22, 
  subq_0.c6 as c23, 
  subq_0.c5 as c24
from 
  (select  
        (select student_id4 from students3)
           as c0, 
        ref_1.student_id as c1, 
        ref_0.ttt as c2, 
        ref_0.xxxxxxxx as c3, 
        ref_1.student_id as c4, 
        ref_1.student_id as c5, 
        ref_1.student_id as c6, 
        ref_0.xxxxxxxx as c7
      from 
        students3 as ref_0
          left join students as ref_1
          on ((((1=1)) 
                and ((ref_0.ttt AND
-- 552910253
 ref_0.ttt) 
                  and (((1=1)) 
                    and ((((1=1)) 
                        or (ref_0.xxxxxxxx !=
-- 1315634022
 ref_0.xxxxxxxx)) 
                      or ((((1<>1)) 
                          and ((ref_0.xxxxxxxx <>
-- 995706887
 ref_0.ttt) 
                            or (ref_0.xxxxxxxx is not NULL))) 
                        and ((ref_1.student_id is NULL) 
                          or ((select student_id from students)
                               is NULL))))))) 
              and (ref_1.student_id3 is not NULL))
      where ref_1.student_id2 is NULL) as subq_0
where TIME_TO_SEC
-- 353828929
(
    subq_0.c4) |
-- 1066077375
 VALUES
-- 1612071710
(
    subq_0.c6)