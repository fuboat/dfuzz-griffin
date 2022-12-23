WITH 
jennifer_0 AS (select  
    ref_0.ttt as c0
  from 
    students3 as ref_0
  where (ref_0.student_id4 XOR
-- 511574682
 ref_0.ttt) 
    or (ref_0.xxxxxxxx <=
-- 2106356264
 ref_0.ttt))
select  
    ref_5.student_id2 as c0, 
    ref_5.student_id3 as c1, 
    (select student_id2 from students)
       as c2, 
    ref_5.student_id3 as c3, 
    subq_1.c1 as c4, 
    ref_1.student_id4 as c5, 
    ref_1.xxxxxxxx as c6, 
    ref_5.student_id3 as c7, 
    ref_1.xxxxxxxx as c8, 
    case when (ref_1.ttt AND
-- 1842734373
 subq_1.c0) 
        or ((select xxxxxxxx from students3)
             LIKE
-- 652055793
 ref_1.xxxxxxxx) then 48 else 48 end
       as c9, 
    case when subq_0.c0 >=
-- 557867750
 null then 65 else 65 end
       as c10
  from 
    students3 as ref_1
          right join (select  
                ref_2.c0 as c0, 
                ref_2.c0 as c1, 
                ref_2.c0 as c2, 
                ref_2.c0 as c3, 
                ref_2.c0 as c4
              from 
                jennifer_0 as ref_2
              where (select student_id4 from students3)
                   &
-- 720770326
 null) as subq_0
          on (ref_1.student_id4 MOD
-- 595379851
 subq_0.c2)
        inner join (select  
              ref_4.xxxxxxxx as c0, 
              ref_3.ttt as c1, 
              2 as c2
            from 
              students3 as ref_3
                inner join students3 as ref_4
                on (ref_4.ttt !=
-- 388568830
 ref_3.ttt)
            where ref_4.xxxxxxxx *
-- 670406819
 ref_3.student_id4) as subq_1
        on (subq_0.c1 is not NULL)
      left join students as ref_5
      on (ref_1.student_id4 = ref_5.student_id )
  where VALUES
-- 1232549909
(
      subq_0.c2) <
-- 2060563645
 ref_1.ttt
