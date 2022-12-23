select  
  subq_0.c0 as c0, 
  nullif(nullif(ref_2.student_id3,
      ref_0.student_id),
    subq_0.c0) as c1
from 
  students as ref_0
        left join (select  
              ref_1.student_id as c0, 
              ref_1.student_id2 as c1
            from 
              students as ref_1
            where ref_1.student_id2 is NULL) as subq_0
        on (subq_0.c1 is not NULL)
      left join students as ref_2
      on ((((select xxxxxxxx from students3)
                 OR
-- 126107205
 null) 
            or (ref_0.student_id <=
-- 559412924
 24)) 
          or ((select xxxxxxxx from students3)
               |
-- 216588711
 (select ttt from students3)
              ))
    right join (select  
          ref_5.xxxxxxxx as c0
        from 
          students as ref_3
            right join students as ref_4
              inner join students3 as ref_5
                right join students3 as ref_6
                on (ref_5.student_id4 &
-- 752392754
 ref_6.student_id4)
              on (ref_6.xxxxxxxx |
-- 216588711
 ref_6.ttt)
            on (ref_6.ttt <>
-- 260152959
 ref_5.student_id4)
        where ref_5.xxxxxxxx &&
-- 160051528
 ref_6.xxxxxxxx) as subq_1
    on (EXISTS (
        select  
            ref_7.student_id4 as c0, 
            (select student_id2 from students)
               as c1
          from 
            students3 as ref_7
              left join students as ref_8
              on (ref_7.xxxxxxxx *
-- 155324914
 (select student_id from students)
                    )
          where ref_7.ttt !=
-- 1804289383
 ref_7.ttt))
where ((ref_0.student_id ||
-- 672032919
 null) 
    and ((select ttt from students3)
         >=
-- 1242608872
 subq_1.c0)) 
  or (case when subq_0.c0 is NULL then case when 16 is NULL then VALUES
-- 1261227241
(
          subq_1.c0) else VALUES
-- 1261227241
(
          subq_1.c0) end
         else case when 16 is NULL then VALUES
-- 1261227241
(
          subq_1.c0) else VALUES
-- 1261227241
(
          subq_1.c0) end
         end
       |
-- 1985433483
 acos
-- 745863593
(
      case when (1<>1) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ))