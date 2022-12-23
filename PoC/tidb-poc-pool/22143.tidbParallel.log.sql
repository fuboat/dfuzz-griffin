select  
  case when (EXISTS (
        select  
            ref_3.ttt as c0, 
            subq_0.c1 as c1, 
            subq_0.c0 as c2, 
            subq_0.c2 as c3, 
            ref_3.student_id4 as c4
          from 
            students3 as ref_3
          where ref_3.xxxxxxxx is NULL)) 
      and (((subq_0.c1 MOD
-- 1960840507
 subq_0.c2) 
          and ((select ttt from students3)
               LIKE
-- 254712913
 (select ttt from students3)
              )) 
        or (case when ((select student_id from students)
                   ||
-- 801844274
 null) 
              and ((select xxxxxxxx from students3)
                   %
-- 2138356941
 subq_0.c1) then null else null end
             XOR
-- 364480337
 subq_0.c3)) then subq_0.c3 else subq_0.c3 end
     as c0, 
  subq_0.c1 as c1
from 
  (select  
        ref_0.student_id3 as c0, 
        ref_1.student_id2 as c1, 
        (select student_id from students)
           as c2, 
        ref_1.student_id2 as c3
      from 
        students as ref_0
          left join students as ref_1
          on (ref_0.student_id3 = ref_1.student_id )
      where (((ref_0.student_id3 is NULL) 
            or (EXISTS (
              select  
                  ref_2.student_id3 as c0, 
                  (select student_id4 from students3)
                     as c1, 
                  ref_2.student_id3 as c2, 
                  ref_2.student_id as c3, 
                  ref_1.student_id as c4, 
                  (select student_id2 from students)
                     as c5, 
                  ref_2.student_id as c6, 
                  ref_0.student_id2 as c7
                from 
                  students as ref_2
                where ((1<>1)) 
                  or ((1=1))))) 
          or ((1=1))) 
        and (((select ttt from students3)
               /
-- 338853646
 ref_0.student_id2) 
          or (null OR
-- 2038453666
 ref_0.student_id3))) as subq_0
where coalesce(coalesce(VALUES
-- 229285268
(
        subq_0.c2),
      case when (null <=
-- 655296118
 subq_0.c1) 
          or (subq_0.c3 <
-- 663114934
 null) then case when null OR
-- 954330691
 subq_0.c3 then null else null end
           else case when null OR
-- 954330691
 subq_0.c3 then null else null end
           end
        ),
    case when subq_0.c1 is NULL then nullif(case when (select ttt from students3)
               MOD
-- 643212957
 (select ttt from students3)
               then null else null end
          ,
        nullif(case when subq_0.c3 <>
-- 1204070909
 (select xxxxxxxx from students3)
                 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ,
          null)) else nullif(case when (select ttt from students3)
               MOD
-- 643212957
 (select ttt from students3)
               then null else null end
          ,
        nullif(case when subq_0.c3 <>
-- 1204070909
 (select xxxxxxxx from students3)
                 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ,
          null)) end
      ) ||
-- 704030677
 (select xxxxxxxx from students3)
    