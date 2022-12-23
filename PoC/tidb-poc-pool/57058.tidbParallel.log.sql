select  
  subq_1.c0 as c0, 
  subq_1.c0 as c1, 
  (select student_id from students)
     as c2, 
  UCASE
-- 1521802050
(
    (select xxxxxxxx from students3)
      ) as c3, 
  subq_1.c2 as c4, 
  IS_IPV4
-- 246088582
(
    (select ttt from students3)
      ) as c5
from 
  (select  
        case when (1<>1) then subq_0.c4 else subq_0.c4 end
           as c0, 
        49 as c1, 
        ref_1.student_id3 as c2, 
        subq_0.c2 as c3, 
        (select student_id2 from students)
           as c4, 
        subq_0.c10 as c5
      from 
        (select  
                ref_0.student_id3 as c0, 
                ref_0.student_id2 as c1, 
                ref_0.student_id as c2, 
                (select ttt from students3)
                   as c3, 
                ref_0.student_id2 as c4, 
                (select student_id from students)
                   as c5, 
                ref_0.student_id as c6, 
                ref_0.student_id3 as c7, 
                ref_0.student_id as c8, 
                ref_0.student_id as c9, 
                ref_0.student_id2 as c10, 
                ref_0.student_id as c11, 
                ref_0.student_id2 as c12
              from 
                students as ref_0
              where (1<>1)) as subq_0
          left join students as ref_1
          on (subq_0.c10 = ref_1.student_id )
      where subq_0.c3 XOR
-- 993967637
 subq_0.c0) as subq_1
where json_valid
-- 373947051
(
    coalesce(case when null <=
-- 2113903881
 subq_1.c0 then case when (select ttt from students3)
               <=
-- 1977648522
 null then null else null end
           else case when (select ttt from students3)
               <=
-- 1977648522
 null then null else null end
           end
        ,
      case when null /
-- 1909002904
 subq_1.c4 then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        )) <=
-- 1977648522
 ABS
-- 1255387090
(
    case when (subq_1.c0 /
-- 2103318776
 (select xxxxxxxx from students3)
            ) 
        and (((select ttt from students3)
               MOD
-- 1184214677
 (select xxxxxxxx from students3)
              ) 
          and (null LIKE
-- 777720504
 subq_1.c1)) then VALUES
-- 311524657
(
        subq_1.c2) else VALUES
-- 311524657
(
        subq_1.c2) end
      )