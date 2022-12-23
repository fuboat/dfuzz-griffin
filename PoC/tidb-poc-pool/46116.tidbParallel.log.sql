select  
  ref_6.student_id2 as c0, 
  ref_9.ttt as c1, 
  subq_1.c3 as c2, 
  coalesce(ref_13.xxxxxxxx,
    ref_10.xxxxxxxx) as c3, 
  ref_10.ttt as c4
from 
  (select  
          80 as c0, 
          subq_0.c3 as c1, 
          (select student_id3 from students)
             as c2, 
          subq_0.c4 as c3
        from 
          (select  
                ref_0.xxxxxxxx as c0, 
                ref_0.ttt as c1, 
                ref_0.xxxxxxxx as c2, 
                ref_0.student_id4 as c3, 
                ref_0.student_id4 as c4, 
                ref_0.xxxxxxxx as c5, 
                ref_0.xxxxxxxx as c6, 
                ref_0.student_id4 as c7, 
                (select student_id4 from students3)
                   as c8, 
                ref_0.student_id4 as c9
              from 
                students3 as ref_0
              where ref_0.xxxxxxxx LIKE
-- 1857201477
 ref_0.ttt) as subq_0
        where subq_0.c1 /
-- 898955126
 subq_0.c6) as subq_1
    inner join students as ref_1
        inner join students as ref_2
          inner join students as ref_3
            left join students as ref_4
                inner join students3 as ref_5
                on (ref_4.student_id3 = ref_5.student_id4 )
              inner join students as ref_6
              on (EXISTS (
                  select  
                      ref_4.student_id2 as c0, 
                      ref_6.student_id3 as c1, 
                      (select student_id3 from students)
                         as c2, 
                      ref_5.student_id4 as c3, 
                      ref_6.student_id as c4, 
                      ref_5.xxxxxxxx as c5, 
                      ref_6.student_id2 as c6
                    from 
                      students3 as ref_7
                    where EXISTS (
                      select  
                          ref_5.ttt as c0, 
                          ref_4.student_id2 as c1, 
                          ref_7.ttt as c2, 
                          ref_4.student_id3 as c3, 
                          ref_5.ttt as c4, 
                          (select student_id from students)
                             as c5, 
                          ref_5.xxxxxxxx as c6, 
                          ref_4.student_id2 as c7
                        from 
                          students3 as ref_8
                        where ((1<>1)) 
                          or (ref_8.xxxxxxxx is NULL))))
            on (ref_5.student_id4 *
-- 884211519
 ref_5.ttt)
          on (ref_2.student_id3 is not NULL)
        on (ref_5.xxxxxxxx ^
-- 932884083
 ref_1.student_id)
      left join students3 as ref_9
        left join students3 as ref_10
              inner join students as ref_11
                left join students3 as ref_12
                on (ref_11.student_id2 = ref_12.student_id4 )
              on (ref_12.xxxxxxxx LIKE
-- 1857201477
 ref_12.ttt)
            left join students3 as ref_13
              inner join students3 as ref_14
              on (ref_13.ttt = ref_14.ttt )
            on (ref_10.student_id4 *
-- 1936526797
 ref_10.xxxxxxxx)
          inner join students as ref_15
          on ((select student_id4 from students3)
                 <>
-- 632236820
 ref_14.xxxxxxxx)
        on (ref_13.student_id4 is NULL)
      on (ref_5.xxxxxxxx = ref_12.xxxxxxxx )
    on ((ref_9.student_id4 is NULL) 
        or (ref_12.ttt >=
-- 1904545986
 ref_2.student_id2))
where VALUES
-- 1168109159
(
    ref_9.xxxxxxxx) ^
-- 1040480202
 INSTR
-- 1599340755
(
    ref_2.student_id3,
    case when ref_12.xxxxxxxx is NULL then null else null end
      )