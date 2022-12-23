select  
  ref_8.student_id4 as c0, 
  COALESCE
-- 631562244
(
    ref_3.ttt) as c1
from 
  (select  
          subq_0.c3 as c0, 
          subq_0.c2 as c1, 
          subq_0.c4 as c2, 
          subq_0.c2 as c3, 
          subq_0.c2 as c4
        from 
          (select  
                ref_0.student_id4 as c0, 
                ref_0.xxxxxxxx as c1, 
                ref_0.student_id4 as c2, 
                ref_0.xxxxxxxx as c3, 
                ref_0.student_id4 as c4
              from 
                students3 as ref_0
              where (ref_0.ttt /
-- 770477853
 ref_0.xxxxxxxx) 
                or (ref_0.student_id4 <=
-- 1909757532
 ref_0.xxxxxxxx)) as subq_0
        where (1=1)) as subq_1
    left join (select  
              ref_1.student_id as c0, 
              ref_1.student_id2 as c1, 
              ref_1.student_id as c2, 
              ref_1.student_id as c3, 
              11 as c4, 
              ref_1.student_id2 as c5, 
              ref_1.student_id2 as c6, 
              ref_1.student_id2 as c7, 
              ref_1.student_id2 as c8, 
              ref_1.student_id as c9, 
              ref_1.student_id3 as c10, 
              ref_1.student_id2 as c11, 
              ref_1.student_id2 as c12
            from 
              students as ref_1
            where ((1<>1)) 
              or ((EXISTS (
                  select  
                      (select student_id4 from students3)
                         as c0
                    from 
                      students as ref_2
                    where (1=1))) 
                and (ref_1.student_id %
-- 1153000820
 null))) as subq_2
        right join students3 as ref_3
        on (ref_3.xxxxxxxx LIKE
-- 719824015
 ref_3.xxxxxxxx)
      right join students3 as ref_4
                right join students as ref_5
                on ((1<>1))
              inner join students3 as ref_6
                right join students3 as ref_7
                on (ref_6.ttt = ref_7.ttt )
              on ((ref_4.ttt *
-- 2033279397
 (select xxxxxxxx from students3)
                      ) 
                  or ((ref_7.xxxxxxxx AND
-- 1752367198
 ref_4.student_id4) 
                    or (ref_7.ttt is not NULL)))
            right join students3 as ref_8
            on (ref_7.ttt &
-- 462166488
 ref_5.student_id2)
          left join students3 as ref_9
            inner join students as ref_10
            on (ref_9.ttt ^
-- 499684410
 ref_9.ttt)
          on (ref_4.student_id4 MOD
-- 1125670350
 ref_7.ttt)
        left join students as ref_11
        on (ref_9.xxxxxxxx !=
-- 1522140470
 ref_7.xxxxxxxx)
      on (ref_6.xxxxxxxx %
-- 1103162496
 ref_10.student_id3)
    on (ref_3.xxxxxxxx &
-- 1653005979
 ref_9.xxxxxxxx)
where VALUES
-- 1677930180
(
    ref_4.ttt) |
-- 1426647847
 ref_9.ttt