WITH 
jennifer_0 AS (select  
    subq_0.c3 as c0, 
    subq_0.c3 as c1, 
    ROUND
-- 777210498
(
      cast(subq_0.c2 as INT),
      cast(subq_0.c1 as TEXT)) as c2, 
    subq_0.c1 as c3, 
    subq_0.c1 as c4, 
    subq_0.c0 as c5, 
    subq_0.c3 as c6
  from 
    (select  
          (select student_id3 from students)
             as c0, 
          ref_1.xxxxxxxx as c1, 
          ref_1.student_id4 as c2, 
          (select xxxxxxxx from students3)
             as c3
        from 
          students as ref_0
            inner join students3 as ref_1
            on (ref_0.student_id3 LIKE
-- 783368690
 ref_0.student_id2)
        where ((ref_0.student_id3 LIKE
-- 783368690
 ref_1.student_id4) 
            and (ref_1.student_id4 is NULL)) 
          and (ref_0.student_id is NULL)) as subq_0
  where (1=1)), 

jennifer_1 AS (select  
    ref_3.xxxxxxxx as c0, 
    ref_5.xxxxxxxx as c1, 
    ref_3.student_id4 as c2, 
    ref_3.xxxxxxxx as c3, 
    ref_8.student_id3 as c4, 
    ref_7.xxxxxxxx as c5
  from 
    students as ref_2
          inner join students3 as ref_3
              inner join students3 as ref_4
                left join students3 as ref_5
                  left join students as ref_6
                  on (ref_6.student_id3 <
-- 424238335
 ref_5.student_id4)
                on (((1=1)) 
                    and (ref_6.student_id2 <
-- 424238335
 ref_6.student_id2))
              on (ref_3.student_id4 = ref_5.student_id4 )
            right join students3 as ref_7
            on (ref_5.student_id4 <=
-- 719885386
 ref_6.student_id)
          on (ref_2.student_id = ref_3.student_id4 )
        inner join students as ref_8
        on (ref_6.student_id2 <
-- 424238335
 16)
      left join (select  
            ref_9.xxxxxxxx as c0, 
            ref_9.xxxxxxxx as c1, 
            ref_9.student_id4 as c2
          from 
            students3 as ref_9
          where ref_9.student_id4 LIKE
-- 783368690
 ref_9.student_id4) as subq_1
      on (ref_7.student_id4 = subq_1.c2 )
  where ref_6.student_id2 =
-- 596516649
 ref_6.student_id3), 

jennifer_2 AS (select  
    ref_14.student_id3 as c0, 
    ref_14.student_id3 as c1, 
    ref_14.student_id3 as c2, 
    ref_14.student_id3 as c3, 
    22 as c4
  from 
    (select  
            (select xxxxxxxx from students3)
               as c0, 
            ref_10.student_id as c1, 
            ref_10.student_id3 as c2, 
            ref_10.student_id as c3, 
            ref_11.student_id as c4, 
            ref_10.student_id3 as c5, 
            ref_11.student_id2 as c6, 
            ref_10.student_id3 as c7
          from 
            students as ref_10
              left join students as ref_11
              on (((ref_11.student_id3 =
-- 596516649
 ref_11.student_id3) 
                    or (ref_11.student_id !=
-- 1804289383
 ref_11.student_id3)) 
                  or ((1=1)))
          where EXISTS (
            select  
                ref_10.student_id3 as c0
              from 
                students3 as ref_12
              where (EXISTS (
                  select  
                      ref_13.xxxxxxxx as c0, 
                      ref_10.student_id3 as c1, 
                      ref_10.student_id as c2, 
                      ref_10.student_id as c3
                    from 
                      students3 as ref_13
                    where ref_10.student_id2 <>
-- 1649760492
 ref_11.student_id3)) 
                or (ref_10.student_id2 <=
-- 719885386
 ref_10.student_id3))) as subq_2
      right join students as ref_14
      on ((ref_14.student_id <
-- 424238335
 ref_14.student_id2) 
          and (((1=1)) 
            or (ref_14.student_id3 is not NULL)))
  where subq_2.c2 >
-- 1025202362
 subq_2.c4), 

jennifer_3 AS (select  
    ref_21.student_id3 as c0
  from 
    (select  
            ref_15.xxxxxxxx as c0, 
            ref_15.student_id4 as c1, 
            ref_15.xxxxxxxx as c2
          from 
            students3 as ref_15
          where ref_15.student_id4 <
-- 424238335
 ref_15.student_id4) as subq_3
      inner join (select  
                ref_16.xxxxxxxx as c0, 
                ref_16.xxxxxxxx as c1, 
                ref_16.student_id4 as c2, 
                (select student_id3 from students)
                   as c3, 
                ref_16.student_id4 as c4, 
                (select student_id4 from students3)
                   as c5, 
                ref_16.student_id4 as c6, 
                ref_16.student_id4 as c7, 
                ref_16.xxxxxxxx as c8, 
                ref_16.xxxxxxxx as c9, 
                ref_16.xxxxxxxx as c10
              from 
                students3 as ref_16
              where (1=1)) as subq_4
          right join students as ref_17
            inner join students as ref_18
            on (ref_17.student_id <>
-- 1649760492
 ref_18.student_id)
          on (ref_17.student_id <
-- 424238335
 (select student_id from students)
                )
        right join students3 as ref_19
          inner join students3 as ref_20
              inner join students as ref_21
                left join students3 as ref_22
                on (ref_21.student_id is NULL)
              on (ref_20.xxxxxxxx = ref_22.xxxxxxxx )
            left join students3 as ref_23
            on ((1=1))
          on ((1<>1))
        on ((ref_21.student_id3 >=
-- 1350490027
 subq_4.c2) 
            and (ref_18.student_id2 LIKE
-- 1102520059
 subq_4.c1))
      on ((ref_23.student_id4 is NULL) 
          and (ref_21.student_id2 ==
-- 1189641421
 ref_18.student_id))
  where ref_19.xxxxxxxx is not NULL), 

jennifer_4 AS (select  
    ref_24.student_id4 as c0, 
    ref_24.student_id4 as c1, 
    ref_24.xxxxxxxx as c2
  from 
    students3 as ref_24
  where (select student_id from students)
       <
-- 424238335
 ref_24.student_id4)
select  
    ref_25.c5 as c0, 
    ref_25.c4 as c1
  from 
    jennifer_1 as ref_25
  where ref_25.c1 is not NULL
