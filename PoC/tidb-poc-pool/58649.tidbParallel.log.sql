WITH 
jennifer_0 AS (select  
    32 as c0, 
    ref_1.student_id2 as c1
  from 
    (select  
            ref_0.student_id as c0, 
            ref_0.student_id as c1, 
            ref_0.student_id3 as c2, 
            ref_0.student_id2 as c3
          from 
            students as ref_0
          where ((select xxxxxxxx from students3)
                 >=
-- 1688156489
 null) 
            and (ref_0.student_id2 is NULL)) as subq_0
      left join students as ref_1
      on ((select xxxxxxxx from students3)
             AND
-- 649826567
 subq_0.c0)
  where (select ttt from students3)
       >=
-- 418775270
 nullif(nullif((select ttt from students3)
          ,
        null),
      coalesce((select ttt from students3)
          ,
        (select ttt from students3)
          ))), 

jennifer_1 AS (select  
    subq_2.c0 as c0
  from 
    (select  
            ref_2.student_id3 as c0, 
            ref_2.student_id3 as c1
          from 
            students as ref_2
          where ref_2.student_id3 is not NULL) as subq_1
      left join (select  
            ref_3.student_id3 as c0, 
            (select student_id3 from students)
               as c1, 
            ref_3.student_id3 as c2, 
            (select student_id from students)
               as c3
          from 
            students as ref_3
          where (1<>1)) as subq_2
      on (subq_1.c1 = subq_2.c0 )
  where subq_1.c0 MOD
-- 652055793
 subq_1.c0), 

jennifer_2 AS (select  
    subq_3.c1 as c0, 
    12 as c1
  from 
    (select  
          ref_4.student_id as c0, 
          (select student_id3 from students)
             as c1, 
          ref_4.student_id as c2, 
          ref_4.student_id as c3, 
          ref_4.student_id3 as c4
        from 
          students as ref_4
        where ref_4.student_id3 XOR
-- 1449277843
 ref_4.student_id3) as subq_3
  where subq_3.c3 is NULL)
select  
    ref_6.c0 as c0, 
    ref_19.c1 as c1, 
    73 as c2, 
    (select student_id3 from students)
       as c3, 
    ref_9.ttt as c4, 
    case when ref_6.c0 XOR
-- 1449277843
 ref_18.student_id2 then ref_8.c0 else ref_8.c0 end
       as c5, 
    (select xxxxxxxx from students3)
       as c6
  from 
    students as ref_5
              right join jennifer_1 as ref_6
              on (EXISTS (
                  select  
                      (select student_id4 from students3)
                         as c0
                    from 
                      students as ref_7
                    where (select xxxxxxxx from students3)
                         &&
-- 1692812949
 ref_7.student_id2))
            inner join jennifer_1 as ref_8
            on (ref_5.student_id3 MOD
-- 955982431
 (select ttt from students3)
                  )
          inner join students3 as ref_9
              inner join students3 as ref_10
              on (ref_9.xxxxxxxx &&
-- 1692812949
 ref_9.student_id4)
            inner join students as ref_11
              inner join jennifer_1 as ref_12
              on (ref_11.student_id2 = ref_12.c0 )
            on (ref_9.student_id4 = ref_11.student_id )
          on (ref_6.c0 = ref_9.student_id4 )
        inner join students as ref_13
            left join students as ref_14
              left join students as ref_15
              on (ref_14.student_id3 = ref_15.student_id )
            on (ref_15.student_id3 is not NULL)
          left join jennifer_2 as ref_16
              right join students3 as ref_17
              on ((select ttt from students3)
                     <
-- 896179453
 ref_16.c1)
            right join students as ref_18
            on (ref_17.xxxxxxxx ||
-- 631794669
 ref_17.ttt)
          on ((ref_17.ttt %
-- 684714733
 ref_17.ttt) 
              or (((((1=1)) 
                    or (ref_18.student_id2 &&
-- 1860923474
 ref_18.student_id2)) 
                  or (ref_17.ttt OR
-- 1456764098
 ref_13.student_id2)) 
                or ((1<>1))))
        on (ref_9.xxxxxxxx ||
-- 708956831
 ref_10.student_id4)
      left join jennifer_2 as ref_19
      on (ref_16.c0 = ref_19.c0 )
  where ref_9.ttt <>
-- 2106356264
 VALUES
-- 323791664
(
      ref_9.ttt)
