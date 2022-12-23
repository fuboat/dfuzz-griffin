WITH 
jennifer_0 AS (select  
    case when (1=1) then (select student_id4 from students3)
         else (select student_id4 from students3)
         end
       as c0, 
    case when cast(coalesce((select student_id4 from students3)
            ,
          subq_0.c2) as INT) LIKE
-- 1102520059
 (select xxxxxxxx from students3)
           then subq_0.c0 else subq_0.c0 end
       as c1, 
    subq_0.c3 as c2, 
    subq_0.c6 as c3, 
    subq_0.c7 as c4
  from 
    (select  
          ref_0.student_id as c0, 
          (select student_id4 from students3)
             as c1, 
          ref_0.student_id as c2, 
          ref_1.student_id3 as c3, 
          ref_2.student_id as c4, 
          (select xxxxxxxx from students3)
             as c5, 
          ref_0.student_id3 as c6, 
          ref_0.student_id as c7
        from 
          students as ref_0
            right join students as ref_1
              inner join students as ref_2
              on (ref_2.student_id3 is not NULL)
            on (ref_1.student_id2 LIKE
-- 1102520059
 (select xxxxxxxx from students3)
                  )
        where EXISTS (
          select  
              (select xxxxxxxx from students3)
                 as c0, 
              ref_3.xxxxxxxx as c1, 
              (select student_id from students)
                 as c2, 
              (select student_id from students)
                 as c3, 
              ref_3.student_id4 as c4, 
              ref_3.student_id4 as c5, 
              ref_3.xxxxxxxx as c6
            from 
              students3 as ref_3
            where ((ref_0.student_id2 >
-- 1025202362
 ref_0.student_id) 
                or (ref_3.xxxxxxxx is not NULL)) 
              or (((1=1)) 
                or (ref_0.student_id MOD
-- 1365180540
 ref_0.student_id)))) as subq_0
  where subq_0.c2 is NULL), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c1 as c1, 
    subq_1.c1 as c2, 
    subq_1.c1 as c3, 
    (select xxxxxxxx from students3)
       as c4
  from 
    (select  
          ref_9.xxxxxxxx as c0, 
          35 as c1
        from 
          students3 as ref_4
                right join students3 as ref_5
                on (ref_4.student_id4 = ref_5.student_id4 )
              right join students3 as ref_6
              on (EXISTS (
                  select  
                      ref_7.student_id as c0, 
                      ref_5.student_id4 as c1
                    from 
                      students as ref_7
                    where EXISTS (
                      select  
                          ref_5.xxxxxxxx as c0, 
                          (select student_id3 from students)
                             as c1, 
                          ref_8.xxxxxxxx as c2
                        from 
                          students3 as ref_8
                        where ref_4.xxxxxxxx is not NULL)))
            inner join students3 as ref_9
            on ((EXISTS (
                  select  
                      ref_9.xxxxxxxx as c0, 
                      ref_10.student_id as c1, 
                      ref_5.student_id4 as c2, 
                      ref_5.xxxxxxxx as c3, 
                      ref_5.xxxxxxxx as c4, 
                      ref_6.xxxxxxxx as c5, 
                      83 as c6
                    from 
                      students as ref_10
                    where ((69 ==
-- 1189641421
 ref_10.student_id) 
                        and (((1<>1)) 
                          or ((ref_5.student_id4 LIKE
-- 1102520059
 ref_6.xxxxxxxx) 
                            or ((ref_9.student_id4 MOD
-- 1365180540
 ref_6.student_id4) 
                              and (((1<>1)) 
                                and (((select student_id from students)
                                       ==
-- 1189641421
 (select student_id4 from students3)
                                      ) 
                                  or ((1=1)))))))) 
                      or (((1=1)) 
                        and (ref_6.xxxxxxxx LIKE
-- 1967513926
 ref_4.xxxxxxxx)))) 
                or (ref_6.student_id4 <>
-- 1649760492
 ref_5.student_id4))
        where ref_9.student_id4 LIKE
-- 783368690
 ref_5.student_id4) as subq_1
  where subq_1.c1 =
-- 596516649
 subq_1.c1), 

jennifer_2 AS (select  
    ref_11.student_id2 as c0
  from 
    students as ref_11
  where ref_11.student_id <
-- 424238335
 ref_11.student_id2), 

jennifer_3 AS (select  
    subq_2.c0 as c0, 
    subq_2.c4 as c1, 
    subq_2.c1 as c2
  from 
    (select  
          case when EXISTS (
              select  
                  ref_13.student_id as c0, 
                  (select student_id3 from students)
                     as c1, 
                  ref_14.student_id4 as c2
                from 
                  students3 as ref_14
                where ref_12.student_id LIKE
-- 1102520059
 cast(null as TEXT)) then 57 else 57 end
             as c0, 
          ref_13.student_id as c1, 
          ref_12.student_id as c2, 
          ref_12.student_id2 as c3, 
          ref_13.student_id as c4, 
          ref_13.student_id2 as c5, 
          ref_13.student_id3 as c6, 
          ref_13.student_id3 as c7, 
          ref_12.student_id2 as c8, 
          83 as c9
        from 
          students as ref_12
            right join students as ref_13
            on (ref_12.student_id = ref_13.student_id )
        where (select student_id from students)
             <=
-- 719885386
 ref_13.student_id) as subq_2
  where EXISTS (
    select  
        ref_15.student_id4 as c0, 
        LEN
-- 6939507
(
          cast(ref_15.xxxxxxxx as TEXT)) as c1, 
        ref_15.student_id4 as c2
      from 
        students3 as ref_15
          inner join students3 as ref_16
          on (ref_16.xxxxxxxx LIKE
-- 2044897763
 subq_2.c0)
      where subq_2.c3 MOD
-- 1365180540
 ref_15.student_id4))
select  
    ref_25.c3 as c0, 
    ref_26.xxxxxxxx as c1, 
    ref_24.c0 as c2, 
    ref_21.c0 as c3
  from 
    students as ref_17
        inner join students3 as ref_18
            left join jennifer_0 as ref_19
              right join jennifer_3 as ref_20
              on (ref_19.c0 = ref_20.c0 )
            on (ref_20.c0 =
-- 596516649
 ref_19.c2)
          inner join jennifer_1 as ref_21
            inner join jennifer_2 as ref_22
              left join students3 as ref_23
              on ((1<>1))
            on (ref_21.c1 LIKE
-- 783368690
 ref_21.c3)
          on (ref_19.c4 LIKE
-- 1102520059
 ref_18.xxxxxxxx)
        on (4 =
-- 596516649
 ref_21.c2)
      inner join jennifer_2 as ref_24
          inner join jennifer_1 as ref_25
            left join students3 as ref_26
            on (ref_26.student_id4 is not NULL)
          on (ref_26.student_id4 <
-- 424238335
 ref_25.c1)
        right join students as ref_27
        on (ref_27.student_id is not NULL)
      on (ref_21.c1 = ref_27.student_id )
  where ref_19.c3 >=
-- 1350490027
 ref_19.c3
