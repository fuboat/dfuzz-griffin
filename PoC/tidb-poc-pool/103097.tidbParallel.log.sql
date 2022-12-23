select  
  ref_5.ttt as c0
from 
  (select  
          ref_4.ttt as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id3 as c2, 
          ref_0.student_id2 as c3
        from 
          students as ref_0
                inner join students3 as ref_1
                on (ref_1.ttt <>
-- 870826427
 ref_0.student_id2)
              inner join students as ref_2
              on ((1=1))
            right join students as ref_3
              right join students3 as ref_4
              on (ref_4.ttt *
-- 1087130583
 ref_4.xxxxxxxx)
            on (ref_1.xxxxxxxx <>
-- 810787842
 ref_4.xxxxxxxx)
        where 15 /
-- 1898823138
 89) as subq_0
    inner join students3 as ref_5
      left join (select  
            ref_6.student_id4 as c0
          from 
            students3 as ref_6
          where EXISTS (
            select  
                ref_6.ttt as c0, 
                (select student_id3 from students)
                   as c1, 
                ref_7.xxxxxxxx as c2, 
                ref_6.student_id4 as c3, 
                ref_7.student_id4 as c4, 
                47 as c5, 
                (select ttt from students3)
                   as c6, 
                ref_7.ttt as c7, 
                ref_7.student_id4 as c8, 
                ref_7.ttt as c9, 
                ref_7.student_id4 as c10, 
                ref_7.xxxxxxxx as c11, 
                ref_6.ttt as c12
              from 
                students3 as ref_7
              where (1<>1))) as subq_1
      on (ref_5.xxxxxxxx ||
-- 490981369
 coalesce((select xxxxxxxx from students3)
              ,
            ref_5.xxxxxxxx))
    on (subq_1.c0 /
-- 1351554236
 ref_5.xxxxxxxx)
where ref_5.student_id4 <>
-- 1962514488
 case when subq_0.c2 ||
-- 1944813581
 case when VALUES
-- 1711990299
(
            subq_0.c0) <=
-- 1834612208
 (select student_id4 from students3)
             then ref_5.ttt else ref_5.ttt end
         then coalesce(nullif(ref_5.xxxxxxxx,
        ref_5.xxxxxxxx),
      ref_5.xxxxxxxx) else coalesce(nullif(ref_5.xxxxxxxx,
        ref_5.xxxxxxxx),
      ref_5.xxxxxxxx) end
    