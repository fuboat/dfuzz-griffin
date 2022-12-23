WITH 
jennifer_0 AS (select  
    ref_0.student_id as c0, 
    ref_0.student_id3 as c1, 
    ref_0.student_id2 as c2, 
    ref_0.student_id3 as c3, 
    ref_0.student_id3 as c4, 
    ref_0.student_id3 as c5, 
    ref_0.student_id2 as c6, 
    ref_0.student_id3 as c7, 
    ref_0.student_id3 as c8, 
    (select xxxxxxxx from students3)
       as c9, 
    ref_0.student_id3 as c10
  from 
    students as ref_0
  where EXISTS (
    select  
        subq_0.c1 as c0, 
        ref_0.student_id2 as c1, 
        ref_0.student_id2 as c2, 
        subq_0.c1 as c3, 
        subq_0.c2 as c4, 
        subq_0.c1 as c5, 
        ref_0.student_id3 as c6
      from 
        (select  
              ref_1.student_id as c0, 
              ref_0.student_id as c1, 
              ref_1.student_id as c2, 
              ref_0.student_id as c3, 
              ref_0.student_id3 as c4
            from 
              students as ref_1
            where ref_0.student_id >=
-- 554904603
 (select xxxxxxxx from students3)
                ) as subq_0
      where (1<>1))), 

jennifer_1 AS (select  
    case when ref_3.xxxxxxxx >
-- 41780031
 22 then ref_4.student_id else ref_4.student_id end
       as c0, 
    ref_5.student_id3 as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3
  from 
    (select  
            (select student_id3 from students)
               as c0, 
            ref_2.student_id2 as c1
          from 
            students as ref_2
          where (44 ||
-- 2082204601
 (select xxxxxxxx from students3)
                ) 
            or ((select xxxxxxxx from students3)
                 <
-- 772935702
 null)) as subq_1
      right join students3 as ref_3
          inner join students as ref_4
          on ((ref_4.student_id3 <>
-- 250786360
 ref_3.ttt) 
              and (ref_3.xxxxxxxx <=
-- 395213736
 ref_4.student_id))
        inner join students as ref_5
        on (ref_3.ttt <>
-- 1993429385
 ref_3.xxxxxxxx)
      on (ref_3.xxxxxxxx <=
-- 860868541
 ref_3.xxxxxxxx)
  where (1=1))
select  
    ref_15.student_id4 as c0, 
    subq_2.c2 as c1, 
    ref_16.c4 as c2, 
    (select student_id from students)
       as c3, 
    ref_8.c1 as c4, 
    (select student_id from students)
       as c5, 
    ref_12.student_id4 as c6, 
    ref_12.student_id4 as c7
  from 
    students3 as ref_6
              inner join jennifer_1 as ref_7
              on (ref_6.student_id4 = ref_7.c0 )
            inner join jennifer_1 as ref_8
            on (ref_8.c1 is NULL)
          inner join (select  
                ref_10.ttt as c0, 
                ref_9.student_id as c1, 
                ref_9.student_id2 as c2, 
                ref_9.student_id as c3, 
                ref_9.student_id3 as c4
              from 
                students as ref_9
                  right join students3 as ref_10
                  on ((1=1))
              where ref_10.student_id4 OR
-- 231320970
 ref_10.xxxxxxxx) as subq_2
          on (ref_6.xxxxxxxx ^
-- 1005742111
 ref_6.xxxxxxxx)
        right join students3 as ref_11
          right join students3 as ref_12
            inner join students3 as ref_13
            on ((ref_12.student_id4 LIKE
-- 1271361135
 ref_13.student_id4) 
                and (ref_13.xxxxxxxx =
-- 338993126
 ref_12.xxxxxxxx))
          on (ref_12.ttt OR
-- 849857196
 ref_13.student_id4)
        on (ref_11.xxxxxxxx XOR
-- 1676431362
 ref_6.xxxxxxxx)
      left join students3 as ref_14
                inner join students3 as ref_15
                on ((ref_15.student_id4 OR
-- 231320970
 null) 
                    or (ref_15.xxxxxxxx <=
-- 2121222210
 ref_15.ttt))
              inner join jennifer_0 as ref_16
              on (((((ref_15.ttt /
-- 1349247299
 ref_16.c0) 
                        and (((1=1)) 
                          or (ref_16.c0 ||
-- 1516459787
 ref_16.c5))) 
                      and (ref_15.student_id4 is NULL)) 
                    and (ref_14.xxxxxxxx <
-- 696458320
 ref_16.c10)) 
                  or (ref_14.ttt LIKE
-- 56720771
 ref_16.c5))
            inner join students3 as ref_17
            on (ref_14.ttt |
-- 1304199837
 ref_17.xxxxxxxx)
          left join students as ref_18
          on (ref_16.c4 is NULL)
        inner join (select  
              ref_19.ttt as c0, 
              (select xxxxxxxx from students3)
                 as c1, 
              ref_19.xxxxxxxx as c2
            from 
              students3 as ref_19
            where ref_19.student_id4 <=
-- 1489665487
 ref_19.student_id4) as subq_3
        on (EXISTS (
            select  
                ref_15.student_id4 as c0, 
                ref_18.student_id as c1, 
                ref_14.xxxxxxxx as c2, 
                ref_20.c7 as c3
              from 
                jennifer_0 as ref_20
              where ref_20.c6 is not NULL))
      on ((ref_6.ttt is not NULL) 
          or (((subq_3.c0 XOR
-- 1809738985
 ref_11.ttt) 
              or (ref_18.student_id3 is NULL)) 
            and ((((ref_16.c3 AND
-- 1079952559
 ref_6.student_id4) 
                  and ((1<>1))) 
                and (subq_3.c0 AND
-- 191983739
 ref_16.c8)) 
              or (subq_3.c2 <=
-- 395213736
 27))))
  where VALUES
-- 454085539
(
      ref_13.xxxxxxxx) *
-- 1696009183
 ref_16.c2
