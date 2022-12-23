select  
  ref_0.student_id3 as c0, 
  MICROSECOND
-- 2081489412
(
    nullif(left
-- 1580650148
(
        subq_0.c0,
        (select xxxxxxxx from students3)
          ),
      case when case when (select xxxxxxxx from students3)
                 /
-- 1967318662
 (select xxxxxxxx from students3)
                 then ref_0.student_id else ref_0.student_id end
             &&
-- 1293914707
 (select xxxxxxxx from students3)
             then (select ttt from students3)
           else (select ttt from students3)
           end
        )) as c1, 
  case when (select ttt from students3)
         OR
-- 162693148
 null then subq_0.c6 else subq_0.c6 end
     as c2, 
  45 as c3
from 
  students as ref_0
    inner join (select  
          ref_2.student_id as c0, 
          ref_1.student_id as c1, 
          ref_3.student_id2 as c2, 
          (select student_id3 from students)
             as c3, 
          ref_1.student_id3 as c4, 
          ref_1.student_id3 as c5, 
          ref_2.student_id as c6
        from 
          students as ref_1
            left join students as ref_2
              right join students as ref_3
                inner join students as ref_4
                on (ref_3.student_id2 is not NULL)
              on (ref_4.student_id3 <=
-- 1976977848
 (select ttt from students3)
                    )
            on ((select xxxxxxxx from students3)
                   &&
-- 542449703
 (select ttt from students3)
                  )
        where ((1=1)) 
          or (((select ttt from students3)
                 <
-- 1395748784
 ref_4.student_id) 
            and ((ref_4.student_id3 ^
-- 160136525
 null) 
              and (EXISTS (
                select  
                    ref_2.student_id2 as c0, 
                    39 as c1, 
                    ref_3.student_id3 as c2
                  from 
                    students3 as ref_5
                  where ref_5.ttt !=
-- 1455242885
 ref_5.ttt))))) as subq_0
    on ((null <=
-- 1346851468
 ref_0.student_id3) 
        or ((select xxxxxxxx from students3)
             XOR
-- 870681054
 case when EXISTS (
              select distinct 
                  ref_0.student_id3 as c0, 
                  subq_0.c5 as c1, 
                  ref_0.student_id3 as c2, 
                  ref_0.student_id2 as c3
                from 
                  students3 as ref_6
                where ref_6.ttt <=
-- 387187794
 ref_6.ttt) then (select ttt from students3)
               else (select ttt from students3)
               end
            ))
where ((1=1)) 
  or (case when (subq_0.c0 AND
-- 406307249
 subq_0.c1) 
        or (subq_0.c2 is NULL) then null else null end
       ||
-- 579480289
 nullif(null,
      case when subq_0.c6 <
-- 1334240774
 (select ttt from students3)
             then VALUES
-- 685280855
(
          subq_0.c6) else VALUES
-- 685280855
(
          subq_0.c6) end
        ))