select  
  ref_5.xxxxxxxx as c0, 
  subq_0.c4 as c1, 
  ref_6.student_id4 as c2, 
  case when MOD
-- 991742780
(
        ref_10.xxxxxxxx,
        ref_9.student_id) >=
-- 1023457753
 subq_0.c2 then subq_1.c2 else subq_1.c2 end
     as c3, 
  (select xxxxxxxx from students3)
     as c4, 
  subq_1.c2 as c5
from 
  (select  
              ref_0.student_id2 as c0, 
              ref_0.student_id3 as c1, 
              ref_0.student_id as c2, 
              ref_0.student_id2 as c3, 
              (select ttt from students3)
                 as c4, 
              ref_0.student_id2 as c5, 
              ref_0.student_id as c6, 
              ref_0.student_id3 as c7, 
              ref_0.student_id3 as c8
            from 
              students as ref_0
            where (1<>1)) as subq_0
        inner join students3 as ref_1
          right join students as ref_2
            inner join students3 as ref_3
            on (100 MOD
-- 2016764524
 ref_3.student_id4)
          on ((1=1))
        on (ref_2.student_id3 is not NULL)
      left join students as ref_4
            left join students3 as ref_5
            on (((1<>1)) 
                and (ref_5.student_id4 is NULL))
          left join students3 as ref_6
            right join students3 as ref_7
              left join students3 as ref_8
              on (ref_8.ttt *
-- 112805732
 ref_8.ttt)
            on (ref_8.student_id4 |
-- 1344593499
 ref_7.student_id4)
          on ((ref_7.ttt <
-- 159259470
 ref_4.student_id2) 
              and (ref_4.student_id2 MOD
-- 2016764524
 (select student_id4 from students3)
                  ))
        inner join students as ref_9
          inner join students3 as ref_10
          on ((1=1))
        on (ref_5.ttt /
-- 1960709859
 ref_8.ttt)
      on (ref_8.ttt |
-- 1859031536
 nullif(ref_5.xxxxxxxx,
            ref_6.xxxxxxxx))
    inner join (select  
          ref_11.student_id as c0, 
          ref_12.student_id3 as c1, 
          coalesce(ref_11.student_id,
            ref_11.student_id3) as c2
        from 
          students as ref_11
            inner join students as ref_12
            on ((select xxxxxxxx from students3)
                   <=
-- 1431419379
 null)
        where null AND
-- 816504794
 null) as subq_1
    on (((1=1)) 
        or (ref_6.ttt <
-- 1504569917
 ref_8.ttt))
where VALUES
-- 332682669
(
    ref_6.xxxxxxxx) %
-- 1656478042
 ref_9.student_id2