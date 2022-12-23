WITH 
jennifer_0 AS (select  
    ref_3.xxxxxxxx as c0, 
    subq_0.c0 as c1, 
    case when ref_2.xxxxxxxx is NULL then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
       as c2, 
    ref_0.xxxxxxxx as c3, 
    ref_0.xxxxxxxx as c4, 
    subq_0.c2 as c5, 
    ref_3.xxxxxxxx as c6
  from 
    students3 as ref_0
      inner join (select  
                ref_1.xxxxxxxx as c0, 
                ref_1.xxxxxxxx as c1, 
                ref_1.xxxxxxxx as c2, 
                ref_1.xxxxxxxx as c3
              from 
                students3 as ref_1
              where (select student_id from students)
                   <>
-- 1649760492
 49) as subq_0
          left join students3 as ref_2
          on ((subq_0.c3 LIKE
-- 2044897763
 (select student_id from students)
                  ) 
              and (subq_0.c2 is NULL))
        inner join students3 as ref_3
        on (69 <=
-- 719885386
 (select student_id from students)
              )
      on ((EXISTS (
            select  
                subq_0.c3 as c0, 
                ref_4.xxxxxxxx as c1, 
                ref_2.xxxxxxxx as c2, 
                ref_3.xxxxxxxx as c3, 
                ref_4.xxxxxxxx as c4, 
                ref_0.xxxxxxxx as c5, 
                7 as c6, 
                ref_5.student_id3 as c7, 
                subq_0.c3 as c8, 
                ref_3.xxxxxxxx as c9
              from 
                students3 as ref_4
                  inner join students as ref_5
                  on (ref_5.student_id3 <=
-- 719885386
 ref_5.student_id2)
              where ref_5.student_id2 >
-- 1025202362
 ref_5.student_id3)) 
          or (ref_3.xxxxxxxx is not NULL))
  where cast(coalesce((select student_id from students)
        ,
      30) as INT) >=
-- 1350490027
 cast(nullif(19,
      case when ref_3.xxxxxxxx is not NULL then 87 else 87 end
        ) as INT)), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4
  from 
    (select  
          case when (EXISTS (
                select  
                    ref_7.xxxxxxxx as c0, 
                    7 as c1, 
                    ref_6.xxxxxxxx as c2, 
                    ref_7.xxxxxxxx as c3, 
                    ref_7.xxxxxxxx as c4
                  from 
                    students3 as ref_7
                  where (ref_7.xxxxxxxx is not NULL) 
                    or ((((((ref_6.xxxxxxxx LIKE
-- 1967513926
 ref_6.xxxxxxxx) 
                              and (((select student_id from students)
                                     >=
-- 1350490027
 51) 
                                or (ref_7.xxxxxxxx is NULL))) 
                            and (EXISTS (
                              select  
                                  (select student_id3 from students)
                                     as c0, 
                                  75 as c1, 
                                  ref_8.xxxxxxxx as c2, 
                                  ref_7.xxxxxxxx as c3, 
                                  ref_6.xxxxxxxx as c4, 
                                  ref_6.xxxxxxxx as c5, 
                                  ref_6.xxxxxxxx as c6, 
                                  ref_6.xxxxxxxx as c7, 
                                  ref_6.xxxxxxxx as c8, 
                                  ref_7.xxxxxxxx as c9, 
                                  62 as c10, 
                                  ref_6.xxxxxxxx as c11, 
                                  ref_6.xxxxxxxx as c12, 
                                  ref_7.xxxxxxxx as c13, 
                                  ref_8.xxxxxxxx as c14, 
                                  (select student_id3 from students)
                                     as c15, 
                                  ref_6.xxxxxxxx as c16, 
                                  ref_7.xxxxxxxx as c17
                                from 
                                  students3 as ref_8
                                where (EXISTS (
                                    select  
                                        ref_7.xxxxxxxx as c0, 
                                        ref_9.xxxxxxxx as c1, 
                                        48 as c2, 
                                        ref_8.xxxxxxxx as c3, 
                                        ref_7.xxxxxxxx as c4, 
                                        ref_9.xxxxxxxx as c5
                                      from 
                                        students3 as ref_9
                                      where ref_7.xxxxxxxx LIKE
-- 1967513926
 ref_8.xxxxxxxx)) 
                                  or ((ref_7.xxxxxxxx LIKE
-- 1967513926
 ref_7.xxxxxxxx) 
                                    or ((1<>1)))))) 
                          or ((1=1))) 
                        or ((select student_id from students)
                             !=
-- 1804289383
 (select student_id from students)
                            )) 
                      or (89 >=
-- 1350490027
 33)))) 
              and (39 <
-- 424238335
 93) then ref_6.xxxxxxxx else ref_6.xxxxxxxx end
             as c0
        from 
          students3 as ref_6
        where case when (select student_id from students)
                 !=
-- 1804289383
 62 then 37 else 37 end
             <
-- 424238335
 76) as subq_1
  where EXISTS (
    select  
        subq_1.c0 as c0, 
        subq_1.c0 as c1, 
        subq_2.c4 as c2
      from 
        (select  
              subq_1.c0 as c0, 
              subq_1.c0 as c1, 
              ref_10.xxxxxxxx as c2, 
              (select xxxxxxxx from students3)
                 as c3, 
              subq_1.c0 as c4, 
              subq_1.c0 as c5, 
              ref_10.xxxxxxxx as c6
            from 
              students3 as ref_10
            where subq_1.c0 is NULL) as subq_2
      where (EXISTS (
          select  
              ref_11.xxxxxxxx as c0
            from 
              students3 as ref_11
                  right join students3 as ref_12
                  on (((1=1)) 
                      or ((1<>1)))
                left join students3 as ref_13
                on (((select student_id from students)
                         LIKE
-- 1102520059
 subq_2.c4) 
                    and ((1<>1)))
            where (select student_id from students)
                 <>
-- 1649760492
 (select student_id from students)
                )) 
        or ((subq_2.c6 LIKE
-- 2044897763
 (select student_id from students)
              ) 
          or (subq_2.c6 is not NULL)))), 

jennifer_2 AS (select  
    cast(coalesce(subq_3.c4,
      subq_3.c3) as TEXT) as c0, 
    subq_3.c4 as c1, 
    subq_3.c5 as c2, 
    subq_3.c6 as c3, 
    subq_3.c0 as c4, 
    subq_3.c0 as c5, 
    subq_3.c4 as c6, 
    subq_3.c1 as c7, 
    subq_3.c1 as c8, 
    subq_3.c0 as c9, 
    cast(coalesce(subq_3.c1,
      subq_3.c0) as TEXT) as c10, 
    subq_3.c4 as c11, 
    case when (subq_3.c0 LIKE
-- 2044897763
 subq_3.c5) 
        or (subq_3.c5 >
-- 1025202362
 subq_3.c5) then subq_3.c0 else subq_3.c0 end
       as c12, 
    subq_3.c5 as c13, 
    subq_3.c4 as c14, 
    case when (1=1) then subq_3.c3 else subq_3.c3 end
       as c15, 
    subq_3.c0 as c16, 
    subq_3.c1 as c17
  from 
    (select  
          ref_17.xxxxxxxx as c0, 
          ref_14.xxxxxxxx as c1, 
          ref_15.student_id as c2, 
          ref_14.xxxxxxxx as c3, 
          ref_17.xxxxxxxx as c4, 
          ref_16.student_id as c5, 
          ref_15.student_id as c6
        from 
          students3 as ref_14
              inner join students as ref_15
              on ((1<>1))
            inner join students as ref_16
              inner join students3 as ref_17
              on (ref_16.student_id2 <=
-- 719885386
 (select student_id from students)
                    )
            on (((1=1)) 
                or (ref_14.xxxxxxxx is not NULL))
        where ref_16.student_id2 ==
-- 1189641421
 ref_16.student_id3) as subq_3
  where ((subq_3.c5 LIKE
-- 1102520059
 subq_3.c1) 
      or (case when subq_3.c2 !=
-- 1804289383
 subq_3.c2 then subq_3.c2 else subq_3.c2 end
           <
-- 424238335
 subq_3.c5)) 
    and (subq_3.c2 ==
-- 1189641421
 (select student_id from students)
        )), 

jennifer_3 AS (select  
    ref_21.student_id2 as c0, 
    subq_4.c7 as c1, 
    ref_21.student_id as c2, 
    ref_21.student_id as c3, 
    subq_4.c11 as c4
  from 
    (select  
            ref_18.xxxxxxxx as c0, 
            ref_20.student_id3 as c1, 
            ref_19.xxxxxxxx as c2, 
            (select xxxxxxxx from students3)
               as c3, 
            ref_20.student_id as c4, 
            ref_20.student_id2 as c5, 
            ref_20.student_id3 as c6, 
            ref_20.student_id as c7, 
            ref_18.xxxxxxxx as c8, 
            ref_18.xxxxxxxx as c9, 
            (select xxxxxxxx from students3)
               as c10, 
            (select xxxxxxxx from students3)
               as c11, 
            ref_18.xxxxxxxx as c12, 
            ref_18.xxxxxxxx as c13, 
            ref_19.xxxxxxxx as c14, 
            (select xxxxxxxx from students3)
               as c15, 
            ref_20.student_id as c16, 
            ref_18.xxxxxxxx as c17, 
            ref_18.xxxxxxxx as c18, 
            (select xxxxxxxx from students3)
               as c19, 
            ref_18.xxxxxxxx as c20, 
            ref_20.student_id as c21, 
            ref_20.student_id2 as c22, 
            ref_18.xxxxxxxx as c23, 
            ref_18.xxxxxxxx as c24, 
            ref_19.xxxxxxxx as c25, 
            ref_18.xxxxxxxx as c26
          from 
            students3 as ref_18
                inner join students3 as ref_19
                on ((select student_id from students)
                       <
-- 424238335
 30)
              inner join students as ref_20
              on (ref_20.student_id3 is NULL)
          where ref_20.student_id2 <=
-- 719885386
 ref_20.student_id) as subq_4
      left join students as ref_21
      on (EXISTS (
          select  
              ref_21.student_id2 as c0, 
              subq_4.c14 as c1, 
              ref_22.student_id as c2, 
              ref_22.student_id3 as c3
            from 
              students as ref_22
            where (select xxxxxxxx from students3)
                 is NULL))
  where (case when EXISTS (
          select  
              ref_21.student_id as c0, 
              ref_21.student_id3 as c1, 
              ref_21.student_id3 as c2, 
              ref_23.student_id3 as c3, 
              ref_23.student_id3 as c4, 
              subq_4.c1 as c5, 
              subq_4.c7 as c6, 
              ref_23.student_id as c7, 
              subq_4.c18 as c8, 
              subq_4.c23 as c9, 
              ref_21.student_id as c10
            from 
              students as ref_23
            where subq_4.c15 is NULL) then case when ref_21.student_id3 <
-- 424238335
 ref_21.student_id2 then subq_4.c22 else subq_4.c22 end
           else case when ref_21.student_id3 <
-- 424238335
 ref_21.student_id2 then subq_4.c22 else subq_4.c22 end
           end
         <>
-- 1649760492
 subq_4.c16) 
    or (subq_4.c1 LIKE
-- 1102520059
 cast(null as TEXT)))
select  
    subq_5.c0 as c0
  from 
    (select  
            ref_26.student_id2 as c0, 
            ref_26.student_id3 as c1
          from 
            jennifer_0 as ref_24
              left join jennifer_1 as ref_25
                right join students as ref_26
                on ((ref_26.student_id3 >=
-- 1350490027
 ref_26.student_id2) 
                    or (ref_26.student_id <=
-- 719885386
 (select student_id from students)
                        ))
              on (ref_26.student_id >
-- 1025202362
 (select student_id from students)
                    )
          where ref_26.student_id >
-- 1025202362
 ref_26.student_id) as subq_5
      inner join (select  
            ref_28.c2 as c0, 
            ref_28.c4 as c1, 
            ref_28.c6 as c2
          from 
            jennifer_2 as ref_27
              inner join jennifer_0 as ref_28
              on (ref_27.c2 ==
-- 1189641421
 ref_27.c2)
          where (((10 >=
-- 1350490027
 ref_27.c2) 
                or (ref_27.c3 ==
-- 1189641421
 (select student_id from students)
                    )) 
              or (ref_28.c5 LIKE
-- 2044897763
 ref_27.c13)) 
            and ((ref_27.c13 >=
-- 1350490027
 ref_27.c3) 
              or ((ref_27.c2 ==
-- 1189641421
 ref_27.c13) 
                or (ref_27.c2 !=
-- 1804289383
 ref_27.c3)))) as subq_6
      on ((1=1))
  where (1<>1)
