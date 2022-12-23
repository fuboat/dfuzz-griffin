select  
  subq_0.c1 as c0, 
  3 as c1, 
  nullif((select student_id from students)
      ,
    (select student_id from students)
      ) as c2, 
  ref_1.student_id2 as c3, 
  ref_1.student_id3 as c4, 
  (select student_id2 from students)
     as c5, 
  subq_1.c0 as c6
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id2 as c2
        from 
          students as ref_0
        where null &
-- 983262489
 (select xxxxxxxx from students3)
            ) as subq_0
    left join students as ref_1
        left join students as ref_2
        on (null <
-- 996029941
 ref_1.student_id)
      inner join (select  
            ref_5.student_id4 as c0, 
            ref_5.ttt as c1
          from 
            students as ref_3
                  left join students as ref_4
                  on (ref_3.student_id2 = ref_4.student_id )
                inner join students3 as ref_5
                on (ref_3.student_id2 = ref_5.student_id4 )
              inner join students as ref_6
              on (ref_5.xxxxxxxx is not NULL)
          where ref_6.student_id is not NULL) as subq_1
      on (JSON_REMOVE
-- 2040614457
(
            subq_1.c0,
            ref_1.student_id3) %
-- 114928237
 ref_1.student_id2)
    on (subq_1.c1 %
-- 1770016228
 subq_0.c2)
where (subq_0.c2 <=
-- 317335177
 case when ref_2.student_id is not NULL then case when subq_0.c1 >
-- 951958779
 subq_1.c0 then case when (null >
-- 555201282
 null) 
            or (ref_1.student_id3 &&
-- 2024890075
 ref_2.student_id) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           else case when (null >
-- 555201282
 null) 
            or (ref_1.student_id3 &&
-- 2024890075
 ref_2.student_id) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           end
         else case when subq_0.c1 >
-- 951958779
 subq_1.c0 then case when (null >
-- 555201282
 null) 
            or (ref_1.student_id3 &&
-- 2024890075
 ref_2.student_id) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           else case when (null >
-- 555201282
 null) 
            or (ref_1.student_id3 &&
-- 2024890075
 ref_2.student_id) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           end
         end
      ) 
  and ((coalesce(case when ref_2.student_id >=
-- 190445432
 ref_2.student_id then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ,
        coalesce((select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            )) <
-- 143772480
 nullif((select xxxxxxxx from students3)
          ,
        VALUES
-- 2057359363
(
          subq_1.c0))) 
    and (subq_0.c1 %
-- 832106133
 ref_2.student_id2))