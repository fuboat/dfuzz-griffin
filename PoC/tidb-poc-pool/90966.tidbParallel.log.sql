select  
  subq_0.c3 as c0, 
  case when ((((ref_0.student_id3 >=
-- 1100549177
 null) 
            and ((1<>1))) 
          and (null ||
-- 1904521677
 null)) 
        and ((select xxxxxxxx from students3)
             &
-- 643434610
 (select ttt from students3)
            )) 
      and (((select ttt from students3)
             !=
-- 504449936
 (select xxxxxxxx from students3)
            ) 
        or (null <=
-- 932722709
 ref_0.student_id3)) then subq_0.c0 else subq_0.c0 end
     as c1
from 
  students as ref_0
    left join (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id3 as c1, 
          JSON_TYPE
-- 892461165
(
            null) as c2, 
          ref_1.student_id3 as c3
        from 
          students as ref_1
        where null %
-- 2064026761
 null) as subq_0
    on (ref_0.student_id is not NULL)
where null <=
-- 552330116
 case when ref_0.student_id OR
-- 1576581320
 VALUES
-- 815121024
(
        ref_0.student_id) then case when (subq_0.c1 is NULL) 
        and (ref_0.student_id >=
-- 167675529
 JSON_QUOTE
-- 288121563
(
            (select xxxxxxxx from students3)
              )) then null else null end
       else case when (subq_0.c1 is NULL) 
        and (ref_0.student_id >=
-- 167675529
 JSON_QUOTE
-- 288121563
(
            (select xxxxxxxx from students3)
              )) then null else null end
       end
    