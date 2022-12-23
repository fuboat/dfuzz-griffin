select  
  subq_1.c7 as c0
from 
  students as ref_0
          right join students as ref_1
          on ((select ttt from students3)
                 |
-- 1044574246
 (select xxxxxxxx from students3)
                )
        inner join (select  
              ref_2.student_id4 as c0, 
              ref_3.student_id4 as c1, 
              ref_2.student_id4 as c2, 
              ref_2.xxxxxxxx as c3, 
              ref_3.ttt as c4
            from 
              students3 as ref_2
                inner join students3 as ref_3
                on (ref_3.student_id4 !=
-- 498900178
 ref_3.student_id4)
            where (1=1)) as subq_0
        on (ref_1.student_id ^
-- 491944264
 96)
      inner join (select  
            ref_4.student_id3 as c0, 
            ref_4.student_id as c1, 
            ref_4.student_id3 as c2, 
            ref_5.ttt as c3, 
            ref_4.student_id2 as c4, 
            47 as c5, 
            3 as c6, 
            ref_5.student_id4 as c7
          from 
            students as ref_4
              left join students3 as ref_5
              on (ref_4.student_id = ref_5.student_id4 )
          where ref_5.xxxxxxxx ^
-- 726857769
 ref_5.xxxxxxxx) as subq_1
      on (subq_0.c0 = subq_1.c0 )
    right join (select  
          ref_6.student_id as c0, 
          (select xxxxxxxx from students3)
             as c1, 
          ref_6.student_id3 as c2, 
          ref_6.student_id3 as c3
        from 
          students as ref_6
        where (select xxxxxxxx from students3)
             ^
-- 726857769
 null) as subq_2
    on (subq_0.c2 = subq_2.c0 )
where (JSON_QUOTE
-- 1085648095
(
      case when subq_2.c1 XOR
-- 657994585
 subq_0.c3 then subq_0.c3 else subq_0.c3 end
        ) >=
-- 724241990
 subq_2.c1) 
  or (subq_2.c3 is NULL)