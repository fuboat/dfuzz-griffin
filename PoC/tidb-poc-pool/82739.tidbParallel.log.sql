select  
  subq_0.c2 as c0, 
  ref_6.student_id2 as c1, 
  ref_6.student_id2 as c2, 
  ref_1.ttt as c3
from 
  students3 as ref_0
          inner join students3 as ref_1
              left join students3 as ref_2
              on (ref_1.xxxxxxxx = ref_2.xxxxxxxx )
            inner join students3 as ref_3
            on (ref_1.xxxxxxxx LIKE
-- 1143932915
 ref_1.xxxxxxxx)
          on ((ref_1.xxxxxxxx LIKE
-- 1143932915
 ref_2.xxxxxxxx) 
              or ((ref_1.xxxxxxxx %
-- 240094112
 ref_1.ttt) 
                or (ref_0.student_id4 <=
-- 1959367596
 ref_2.student_id4)))
        inner join students as ref_4
          inner join students3 as ref_5
            inner join students as ref_6
            on ((ref_6.student_id3 XOR
-- 1431399260
 ref_5.ttt) 
                or ((ref_5.ttt <=
-- 176476224
 ref_5.xxxxxxxx) 
                  or (ref_6.student_id is not NULL)))
          on (ref_4.student_id2 is NULL)
        on (ref_2.xxxxxxxx MOD
-- 1420169790
 ref_5.student_id4)
      right join (select  
            ref_8.xxxxxxxx as c0, 
            ref_8.student_id4 as c1, 
            ref_7.ttt as c2, 
            ref_7.xxxxxxxx as c3, 
            ref_7.ttt as c4
          from 
            students3 as ref_7
              inner join students3 as ref_8
              on (ref_7.xxxxxxxx >=
-- 778070285
 ref_8.ttt)
          where ref_7.xxxxxxxx !=
-- 469283917
 ref_7.student_id4) as subq_0
      on (((1=1)) 
          or (ref_5.student_id4 ||
-- 722480751
 ref_4.student_id3))
    right join (select  
          ref_9.student_id3 as c0
        from 
          students as ref_9
        where case when (((select xxxxxxxx from students3)
                     ^
-- 1989753853
 ref_9.student_id3) 
                or (null *
-- 2011261157
 (select ttt from students3)
                    )) 
              and (ref_9.student_id3 /
-- 368163787
 (select ttt from students3)
                  ) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             OR
-- 1765097602
 (select xxxxxxxx from students3)
            ) as subq_1
    on (ref_4.student_id2 is not NULL)
where coalesce(case when (ref_0.ttt >=
-- 605419535
 ref_1.student_id4) 
        and (VALUES
-- 472401461
(
            subq_0.c1) ||
-- 722480751
 (select student_id from students)
            ) then ref_2.student_id4 else ref_2.student_id4 end
      ,
    ref_4.student_id) <
-- 614650272
 subq_0.c3