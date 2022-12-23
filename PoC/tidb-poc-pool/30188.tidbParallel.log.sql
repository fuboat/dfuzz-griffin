select  
  (select ttt from students3)
     as c0, 
  ref_4.student_id as c1, 
  subq_0.c0 as c2, 
  subq_1.c0 as c3, 
  subq_0.c2 as c4, 
  subq_1.c0 as c5, 
  case when (select ttt from students3)
         *
-- 1849557795
 subq_0.c0 then case when null >=
-- 1256437032
 subq_0.c6 then ref_4.student_id3 else ref_4.student_id3 end
       else case when null >=
-- 1256437032
 subq_0.c6 then ref_4.student_id3 else ref_4.student_id3 end
       end
     as c6, 
  subq_1.c0 as c7, 
  subq_0.c5 as c8
from 
  (select  
          ref_1.student_id3 as c0, 
          ref_0.student_id2 as c1, 
          ref_1.student_id as c2, 
          ref_1.student_id as c3, 
          ref_1.student_id3 as c4, 
          ref_1.student_id3 as c5, 
          ref_0.student_id as c6
        from 
          students as ref_0
              right join students as ref_1
              on ((select ttt from students3)
                     OR
-- 1203465657
 (select ttt from students3)
                    )
            right join students3 as ref_2
            on (ref_1.student_id3 = ref_2.student_id4 )
        where (ref_2.ttt =
-- 1340051498
 ref_1.student_id2) 
          and ((ref_2.ttt !=
-- 2052854602
 ref_2.ttt) 
            or ((1=1)))) as subq_0
    right join (select  
            ref_3.student_id3 as c0
          from 
            students as ref_3
          where (1<>1)) as subq_1
      inner join students as ref_4
      on ((select ttt from students3)
             =
-- 865640296
 case when ((1=1)) 
              and (ref_4.student_id2 ||
-- 218925238
 subq_1.c0) then (select ttt from students3)
               else (select ttt from students3)
               end
            )
    on (subq_0.c3 OR
-- 1523783727
 coalesce(subq_0.c0,
          (select student_id4 from students3)
            ))
where VALUES
-- 123065643
(
    ref_4.student_id2) *
-- 968961127
 case when concat_ws
-- 1141376468
(
        ref_4.student_id,
        case when (1<>1) then null else null end
          ) !=
-- 585429566
 (select xxxxxxxx from students3)
         then case when JSON_ARRAY
-- 587501685
(
          (select xxxxxxxx from students3)
            ) XOR
-- 91431327
 case when ((select xxxxxxxx from students3)
                 |
-- 419237027
 subq_0.c1) 
            and (ref_4.student_id2 is NULL) then null else null end
           then case when null %
-- 613418791
 null then CONCAT_WS
-- 1673561342
(
          null,
          (select ttt from students3)
            ) else CONCAT_WS
-- 1673561342
(
          null,
          (select ttt from students3)
            ) end
         else case when null %
-- 613418791
 null then CONCAT_WS
-- 1673561342
(
          null,
          (select ttt from students3)
            ) else CONCAT_WS
-- 1673561342
(
          null,
          (select ttt from students3)
            ) end
         end
       else case when JSON_ARRAY
-- 587501685
(
          (select xxxxxxxx from students3)
            ) XOR
-- 91431327
 case when ((select xxxxxxxx from students3)
                 |
-- 419237027
 subq_0.c1) 
            and (ref_4.student_id2 is NULL) then null else null end
           then case when null %
-- 613418791
 null then CONCAT_WS
-- 1673561342
(
          null,
          (select ttt from students3)
            ) else CONCAT_WS
-- 1673561342
(
          null,
          (select ttt from students3)
            ) end
         else case when null %
-- 613418791
 null then CONCAT_WS
-- 1673561342
(
          null,
          (select ttt from students3)
            ) else CONCAT_WS
-- 1673561342
(
          null,
          (select ttt from students3)
            ) end
         end
       end
    