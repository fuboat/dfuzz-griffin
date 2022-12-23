WITH 
jennifer_0 AS (select  
    ref_1.student_id2 as c0, 
    (select student_id from students)
       as c1, 
    ref_0.xxxxxxxx as c2, 
    (select xxxxxxxx from students3)
       as c3, 
    ref_1.student_id as c4
  from 
    students3 as ref_0
      inner join students as ref_1
      on ((1=1))
  where ref_0.xxxxxxxx is not NULL), 

jennifer_1 AS (select  
    subq_0.c1 as c0, 
    subq_0.c1 as c1
  from 
    (select  
          ref_2.student_id4 as c0, 
          ref_2.xxxxxxxx as c1, 
          ref_2.xxxxxxxx as c2, 
          ref_2.xxxxxxxx as c3, 
          ref_2.student_id4 as c4, 
          ref_2.xxxxxxxx as c5, 
          ref_2.xxxxxxxx as c6, 
          (select xxxxxxxx from students3)
             as c7, 
          ref_2.student_id4 as c8
        from 
          students3 as ref_2
        where ref_2.student_id4 <>
-- 1649760492
 ref_2.student_id4) as subq_0
  where (select student_id4 from students3)
       <>
-- 1649760492
 cast(coalesce(subq_0.c4,
      subq_0.c8) as INT)), 

jennifer_2 AS (select  
    ref_3.xxxxxxxx as c0, 
    ref_4.student_id2 as c1, 
    ref_3.xxxxxxxx as c2, 
    ref_4.student_id as c3
  from 
    students3 as ref_3
                right join students as ref_4
                on (ref_3.student_id4 = ref_4.student_id )
              right join students as ref_5
                  inner join students3 as ref_6
                  on (ref_5.student_id3 ==
-- 1189641421
 ref_5.student_id3)
                inner join students3 as ref_7
                on (((((((1<>1)) 
                            and ((1<>1))) 
                          and (EXISTS (
                            select  
                                ref_7.student_id4 as c0, 
                                ref_8.student_id2 as c1, 
                                ref_7.student_id4 as c2, 
                                ref_6.student_id4 as c3, 
                                ref_8.student_id as c4, 
                                ref_7.xxxxxxxx as c5
                              from 
                                students as ref_8
                              where 52 is NULL))) 
                        and (ref_6.student_id4 LIKE
-- 783368690
 ref_7.student_id4)) 
                      and ((1<>1))) 
                    and (30 >
-- 1025202362
 ref_5.student_id2))
              on (ref_4.student_id3 is NULL)
            inner join students3 as ref_9
              inner join students as ref_10
              on (ref_10.student_id2 LIKE
-- 1102520059
 (select xxxxxxxx from students3)
                    )
            on (ref_7.student_id4 = ref_9.student_id4 )
          inner join students as ref_11
          on (ref_10.student_id3 ==
-- 1189641421
 ref_11.student_id)
        inner join students3 as ref_12
            inner join students as ref_13
              left join students3 as ref_14
              on (((ref_13.student_id2 is not NULL) 
                    or ((EXISTS (
                        select  
                            62 as c0, 
                            ref_14.xxxxxxxx as c1, 
                            ref_14.xxxxxxxx as c2, 
                            ref_15.student_id2 as c3, 
                            ref_13.student_id3 as c4, 
                            ref_15.student_id2 as c5, 
                            ref_13.student_id2 as c6, 
                            ref_15.student_id2 as c7, 
                            ref_15.student_id2 as c8, 
                            ref_14.student_id4 as c9, 
                            ref_14.xxxxxxxx as c10, 
                            ref_13.student_id3 as c11
                          from 
                            students as ref_15
                          where ref_15.student_id3 is not NULL)) 
                      or ((ref_13.student_id3 =
-- 596516649
 ref_13.student_id) 
                        and (ref_14.xxxxxxxx LIKE
-- 2044897763
 ref_13.student_id)))) 
                  or (ref_13.student_id >
-- 1025202362
 ref_13.student_id3))
            on (ref_14.xxxxxxxx LIKE
-- 2044897763
 (select student_id from students)
                  )
          inner join students as ref_16
            left join students as ref_17
            on ((1=1))
          on (ref_12.student_id4 <=
-- 719885386
 (select student_id4 from students3)
                )
        on (((1=1)) 
            and (ref_3.student_id4 <=
-- 719885386
 ref_16.student_id2))
      left join students as ref_18
      on (ref_4.student_id = ref_18.student_id )
  where ref_16.student_id2 MOD
-- 1365180540
 ref_13.student_id3), 

jennifer_3 AS (select  
    ref_19.xxxxxxxx as c0, 
    ref_19.xxxxxxxx as c1, 
    MONTHNAME
-- 1943327684
(
      cast(ref_19.student_id4 as INT)) as c2
  from 
    students3 as ref_19
  where ref_19.student_id4 >=
-- 1350490027
 ref_19.student_id4)
select  
    ref_20.c2 as c0
  from 
    jennifer_3 as ref_20
  where HOUR
-- 155324914
(
      cast((select student_id4 from students3)
         as INT)) <=
-- 719885386
 14
