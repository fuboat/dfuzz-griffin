select  
  subq_0.c2 as c0, 
  case when subq_0.c12 /
-- 971899228
 (select ttt from students3)
         then subq_0.c0 else subq_0.c0 end
     as c1
from 
  (select  
        ref_4.student_id as c0, 
        ref_6.student_id as c1, 
        ref_1.student_id4 as c2, 
        ref_4.student_id3 as c3, 
        ref_6.student_id as c4, 
        ref_4.student_id as c5, 
        ref_5.student_id4 as c6, 
        ref_5.student_id4 as c7, 
        ref_6.student_id3 as c8, 
        case when EXISTS (
            select  
                ref_8.student_id as c0, 
                ref_2.student_id4 as c1
              from 
                students as ref_9
              where (1=1)) then ref_0.student_id else ref_0.student_id end
           as c9, 
        ref_5.student_id4 as c10, 
        ref_8.student_id2 as c11, 
        ref_3.student_id3 as c12
      from 
        students as ref_0
            left join students3 as ref_1
              left join students3 as ref_2
                inner join students as ref_3
                on (ref_2.student_id4 ||
-- 216588711
 ref_2.ttt)
              on (ref_1.ttt = ref_2.ttt )
            on ((1=1))
          right join students as ref_4
              left join students3 as ref_5
                left join students as ref_6
                on (EXISTS (
                    select  
                        ref_7.student_id as c0
                      from 
                        students as ref_7
                      where ref_5.student_id4 is NULL))
              on (ref_5.xxxxxxxx /
-- 1784639529
 ref_4.student_id3)
            left join students as ref_8
            on ((select xxxxxxxx from students3)
                   =
-- 1307565984
 ref_6.student_id2)
          on (ref_2.ttt &
-- 1585990364
 ref_2.xxxxxxxx)
      where ref_5.student_id4 <=
-- 705178736
 ref_8.student_id) as subq_0
where EXISTS (
  select  
      ref_14.ttt as c0
    from 
      students as ref_10
            inner join students3 as ref_11
              right join students3 as ref_12
                left join students as ref_13
                on (ref_12.ttt XOR
-- 1369356620
 (select student_id from students)
                      )
              on (subq_0.c7 is NULL)
            on (subq_0.c9 LIKE
-- 1328104339
 ref_12.xxxxxxxx)
          left join students3 as ref_14
            inner join students3 as ref_15
                right join students3 as ref_16
                on (ref_16.xxxxxxxx XOR
-- 993967637
 subq_0.c3)
              left join students as ref_17
              on (ref_15.xxxxxxxx ^
-- 1858504292
 subq_0.c8)
            on ((1=1))
          on ((ref_15.xxxxxxxx /
-- 1784639529
 ref_17.student_id3) 
              or (ref_16.student_id4 &
-- 752392754
 ref_12.xxxxxxxx))
        right join students3 as ref_18
        on ((ref_15.ttt &&
-- 1975960378
 ref_11.ttt) 
            and (EXISTS (
              select  
                  ref_13.student_id3 as c0
                from 
                  students as ref_19
                where (1=1))))
    where (((ref_10.student_id3 LIKE
-- 1328104339
 ref_18.xxxxxxxx) 
          or (ref_11.xxxxxxxx ^
-- 1968217462
 ref_15.ttt)) 
        and (VALUES
-- 1261227241
(
            ref_11.xxxxxxxx) >=
-- 452867621
 ref_17.student_id)) 
      and (EXISTS (
        select  
            ref_11.xxxxxxxx as c0, 
            ref_10.student_id3 as c1, 
            ref_17.student_id3 as c2, 
            ref_13.student_id3 as c3, 
            ref_13.student_id3 as c4, 
            ref_16.xxxxxxxx as c5, 
            ref_11.student_id4 as c6, 
            ref_16.xxxxxxxx as c7
          from 
            students as ref_20
          where ref_18.ttt *
-- 160051528
 subq_0.c6)))