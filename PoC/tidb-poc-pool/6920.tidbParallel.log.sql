select  
  JSON_STORAGE_SIZE
-- 91189626
(
    case when ref_6.student_id3 >
-- 1182757514
 subq_2.c0 then (select ttt from students3)
         else (select ttt from students3)
         end
      ) as c0, 
  ref_9.xxxxxxxx as c1, 
  ref_6.student_id3 as c2, 
  subq_3.c0 as c3, 
  54 as c4, 
  ref_6.student_id3 as c5
from 
  (select  
          subq_0.c0 as c0, 
          subq_0.c2 as c1, 
          subq_0.c5 as c2
        from 
          (select  
                ref_0.student_id4 as c0, 
                ref_0.ttt as c1, 
                ref_0.ttt as c2, 
                50 as c3, 
                ref_0.xxxxxxxx as c4, 
                ref_0.xxxxxxxx as c5
              from 
                students3 as ref_0
              where ((1=1)) 
                and (EXISTS (
                  select  
                      ref_1.xxxxxxxx as c0, 
                      ref_0.student_id4 as c1, 
                      ref_0.student_id4 as c2, 
                      ref_0.ttt as c3
                    from 
                      students3 as ref_1
                    where ref_1.student_id4 OR
-- 664531776
 ref_0.ttt))) as subq_0
        where ((EXISTS (
              select  
                  subq_0.c5 as c0, 
                  ref_2.student_id2 as c1, 
                  (select student_id from students)
                     as c2, 
                  ref_2.student_id2 as c3, 
                  subq_0.c5 as c4, 
                  subq_0.c4 as c5
                from 
                  students as ref_2
                where EXISTS (
                  select  
                      (select student_id4 from students3)
                         as c0, 
                      ref_3.student_id4 as c1
                    from 
                      students3 as ref_3
                    where (1<>1)))) 
            and ((subq_0.c0 <=
-- 2054612690
 subq_0.c5) 
              or ((1<>1)))) 
          or (((1<>1)) 
            or (subq_0.c4 is not NULL))) as subq_1
    right join students as ref_4
        left join (select  
              ref_5.student_id3 as c0
            from 
              students as ref_5
            where ref_5.student_id3 <=
-- 104705919
 null) as subq_2
        on (ref_4.student_id = subq_2.c0 )
      inner join students as ref_6
        inner join (select  
                ref_7.student_id as c0
              from 
                students as ref_7
              where ref_7.student_id3 AND
-- 381321256
 null) as subq_3
          left join students3 as ref_8
            inner join students3 as ref_9
            on (ref_8.ttt MOD
-- 1787590802
 ref_9.student_id4)
          on (ref_8.xxxxxxxx is not NULL)
        on (subq_3.c0 is not NULL)
      on (ref_6.student_id ||
-- 2048781768
 ref_9.ttt)
    on ((ref_4.student_id2 LIKE
-- 1743806378
 ref_9.xxxxxxxx) 
        and (ref_9.ttt >=
-- 984347131
 subq_1.c1))
where (nullif(subq_1.c1,
      (select ttt from students3)
        ) OR
-- 1557709113
 ref_8.ttt) 
  or (ref_4.student_id3 &
-- 987223698
 VALUES
-- 445825888
(
      subq_1.c2))