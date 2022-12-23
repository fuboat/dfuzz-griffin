select  
  subq_0.c0 as c0, 
  JSON_MERGE
-- 965688959
(
    ref_6.xxxxxxxx,
    ref_6.student_id4) as c1, 
  85 as c2, 
  case when EXISTS (
      select  
          96 as c0, 
          subq_1.c0 as c1, 
          ref_5.student_id as c2, 
          (select student_id from students)
             as c3
        from 
          students as ref_8
        where (ref_6.ttt <>
-- 2047802363
 ref_6.ttt) 
          or ((ref_5.student_id is NULL) 
            or (((1=1)) 
              or ((1<>1))))) then subq_0.c1 else subq_0.c1 end
     as c3
from 
  (select  
            ref_0.xxxxxxxx as c0, 
            ref_1.student_id as c1
          from 
            students3 as ref_0
              right join students as ref_1
              on ((ref_0.xxxxxxxx =
-- 1479214144
 ref_1.student_id3) 
                  or (ref_1.student_id2 |
-- 517574168
 ref_0.xxxxxxxx))
          where ref_0.xxxxxxxx ^
-- 1121659524
 ref_0.xxxxxxxx) as subq_0
      inner join (select  
                ref_2.student_id4 as c0
              from 
                students3 as ref_2
              where (1=1)) as subq_1
          right join students as ref_3
            left join students as ref_4
              left join students as ref_5
              on (ref_4.student_id3 = ref_5.student_id )
            on ((1<>1))
          on (null <=
-- 1989344198
 null)
        right join students3 as ref_6
        on (ref_5.student_id = ref_6.student_id4 )
      on (ref_6.ttt MOD
-- 1777318074
 ref_3.student_id2)
    left join students as ref_7
    on (ref_6.ttt AND
-- 44495950
 ref_6.xxxxxxxx)
where VALUES
-- 806465268
(
    ref_6.xxxxxxxx) /
-- 160370627
 ref_6.ttt