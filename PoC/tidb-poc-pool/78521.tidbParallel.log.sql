select  
  ref_5.student_id2 as c0, 
  ref_3.student_id as c1, 
  subq_0.c1 as c2, 
  ref_8.student_id as c3, 
  48 as c4, 
  ref_4.student_id2 as c5, 
  ref_10.ttt as c6, 
  subq_0.c1 as c7
from 
  (select  
          ref_1.student_id as c0, 
          ref_2.student_id4 as c1, 
          ref_1.student_id2 as c2, 
          51 as c3, 
          case when (((1<>1)) 
                or (ref_0.student_id is NULL)) 
              and (ref_1.student_id is NULL) then ref_1.student_id else ref_1.student_id end
             as c4
        from 
          students as ref_0
              inner join students as ref_1
              on (null ^
-- 248573965
 ref_1.student_id3)
            left join students3 as ref_2
            on (ref_2.xxxxxxxx &&
-- 2091037287
 ref_2.xxxxxxxx)
        where ref_2.xxxxxxxx &&
-- 177149193
 ref_2.ttt) as subq_0
    left join students as ref_3
                left join students as ref_4
                on ((select xxxxxxxx from students3)
                       ||
-- 364480337
 (select ttt from students3)
                      )
              inner join students as ref_5
              on (EXISTS (
                  select  
                      ref_3.student_id3 as c0, 
                      ref_6.student_id2 as c1, 
                      ref_5.student_id2 as c2, 
                      ref_3.student_id3 as c3
                    from 
                      students as ref_6
                    where null /
-- 224057306
 (select ttt from students3)
                        ))
            inner join students3 as ref_7
            on ((ref_7.xxxxxxxx >=
-- 2084271978
 ref_7.ttt) 
                and (ref_3.student_id2 is NULL))
          inner join students as ref_8
            right join students as ref_9
            on (ref_9.student_id2 is NULL)
          on (ref_4.student_id = ref_8.student_id )
        left join students3 as ref_10
        on (((1=1)) 
            or (ref_4.student_id3 is NULL))
      left join students as ref_11
      on (ref_5.student_id is not NULL)
    on (((((select student_id4 from students3)
                 OR
-- 1967948818
 ref_10.ttt) 
            or ((1=1))) 
          and (ref_10.xxxxxxxx <>
-- 702320482
 subq_0.c0)) 
        or ((44 is not NULL) 
          and ((1=1))))
where VALUES
-- 881982869
(
    ref_8.student_id) <=
-- 898073077
 subq_0.c4