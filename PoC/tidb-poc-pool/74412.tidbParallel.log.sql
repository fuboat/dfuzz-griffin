WITH 
jennifer_0 AS (select  
    subq_0.c5 as c0, 
    RIGHT
-- 357984240
(
      subq_0.c4,
      subq_0.c4) as c1, 
    ref_1.student_id3 as c2, 
    ref_1.student_id as c3, 
    (select student_id4 from students3)
       as c4, 
    ref_5.student_id2 as c5, 
    ref_0.student_id2 as c6
  from 
    students as ref_0
        right join students as ref_1
        on (((1<>1)) 
            and ((null !=
-- 1315634022
 null) 
              or (ref_0.student_id3 %
-- 412776091
 ref_0.student_id2)))
      inner join (select  
              ref_2.student_id2 as c0, 
              ref_2.student_id3 as c1, 
              ref_2.student_id2 as c2, 
              ref_2.student_id2 as c3, 
              ref_2.student_id as c4, 
              ref_2.student_id2 as c5, 
              ref_2.student_id as c6, 
              ref_2.student_id as c7, 
              (select xxxxxxxx from students3)
                 as c8, 
              ref_2.student_id2 as c9, 
              ref_2.student_id3 as c10
            from 
              students as ref_2
            where ((null =
-- 476667372
 (select ttt from students3)
                    ) 
                and ((select ttt from students3)
                     %
-- 1059961393
 null)) 
              or (((EXISTS (
                    select  
                        ref_2.student_id as c0, 
                        ref_2.student_id3 as c1, 
                        ref_2.student_id3 as c2, 
                        ref_3.student_id4 as c3, 
                        ref_2.student_id as c4, 
                        ref_2.student_id as c5, 
                        (select ttt from students3)
                           as c6, 
                        ref_3.ttt as c7, 
                        ref_2.student_id as c8
                      from 
                        students3 as ref_3
                      where EXISTS (
                        select  
                            ref_2.student_id3 as c0, 
                            (select student_id from students)
                               as c1, 
                            63 as c2, 
                            ref_3.xxxxxxxx as c3
                          from 
                            students3 as ref_4
                          where (1<>1)))) 
                  or ((1=1))) 
                or ((1=1)))) as subq_0
        inner join students as ref_5
        on (subq_0.c3 = ref_5.student_id )
      on (68 is not NULL)
  where SHA1
-- 1871812298
(
      subq_0.c8) >=
-- 739273303
 VALUES
-- 1851329519
(
      subq_0.c8)), 

jennifer_1 AS (select  
    subq_1.c10 as c0, 
    subq_1.c7 as c1, 
    subq_1.c10 as c2, 
    subq_1.c7 as c3, 
    subq_1.c9 as c4, 
    (select ttt from students3)
       as c5, 
    subq_1.c5 as c6, 
    2 as c7
  from 
    (select  
          ref_14.student_id3 as c0, 
          ref_10.xxxxxxxx as c1, 
          ref_12.student_id4 as c2, 
          ref_8.student_id as c3, 
          ref_8.student_id3 as c4, 
          ref_10.ttt as c5, 
          ref_12.student_id4 as c6, 
          ref_11.xxxxxxxx as c7, 
          ref_10.xxxxxxxx as c8, 
          ref_7.student_id as c9, 
          ref_7.student_id as c10
        from 
          students3 as ref_6
              right join students as ref_7
                  inner join students as ref_8
                  on (EXISTS (
                      select  
                          ref_8.student_id2 as c0, 
                          ref_9.ttt as c1
                        from 
                          students3 as ref_9
                        where ref_9.ttt >
-- 846942590
 ref_9.student_id4))
                right join students3 as ref_10
                on ((74 is NULL) 
                    or (ref_10.xxxxxxxx &&
-- 1255179497
 ref_10.ttt))
              on (ref_10.ttt >=
-- 1486222842
 ref_8.student_id2)
            inner join students3 as ref_11
              right join students3 as ref_12
                  inner join students as ref_13
                  on (null !=
-- 1804289383
 ref_12.ttt)
                inner join students as ref_14
                on (ref_12.ttt /
-- 653468858
 ref_12.xxxxxxxx)
              on (ref_12.ttt =
-- 476667372
 null)
            on ((((ref_12.student_id4 <>
-- 1176911340
 ref_12.ttt) 
                    or (ref_14.student_id2 LIKE
-- 136495343
 ref_11.ttt)) 
                  or (ref_8.student_id3 is not NULL)) 
                or (ref_13.student_id is not NULL))
        where ((ref_13.student_id2 is not NULL) 
            or ((1<>1))) 
          and (ref_11.xxxxxxxx <>
-- 1469262009
 (select student_id4 from students3)
              )) as subq_1
  where ((subq_1.c5 !=
-- 1804289383
 subq_1.c5) 
      and (subq_1.c1 <
-- 502278611
 coalesce(subq_1.c5,
          subq_1.c5))) 
    and (subq_1.c8 *
-- 2142757034
 subq_1.c5)), 

jennifer_2 AS (select  
    subq_2.c1 as c0, 
    CHAR
-- 1715207829
(
      subq_2.c6,
      subq_2.c10) as c1, 
    subq_2.c10 as c2, 
    subq_2.c1 as c3, 
    subq_2.c1 as c4, 
    subq_2.c0 as c5, 
    subq_2.c9 as c6
  from 
    (select  
          ref_15.ttt as c0, 
          ref_15.student_id4 as c1, 
          ref_15.student_id4 as c2, 
          ref_15.ttt as c3, 
          ref_15.student_id4 as c4, 
          ref_15.xxxxxxxx as c5, 
          ref_15.xxxxxxxx as c6, 
          ref_15.ttt as c7, 
          69 as c8, 
          ref_15.ttt as c9, 
          ref_15.xxxxxxxx as c10, 
          ref_15.ttt as c11
        from 
          students3 as ref_15
        where (select xxxxxxxx from students3)
             %
-- 1100661313
 ref_15.xxxxxxxx) as subq_2
  where subq_2.c8 <>
-- 1876855542
 subq_2.c1), 

jennifer_3 AS (select  
    subq_3.c0 as c0, 
    subq_3.c0 as c1, 
    nullif(subq_3.c0,
      subq_3.c0) as c2, 
    subq_3.c0 as c3
  from 
    (select  
          ref_16.xxxxxxxx as c0
        from 
          students3 as ref_16
        where ref_16.student_id4 is not NULL) as subq_3
  where subq_3.c0 |
-- 1959343768
 subq_3.c0)
select  
    subq_4.c0 as c0, 
    26 as c1, 
    subq_4.c1 as c2, 
    subq_4.c1 as c3, 
    JSON_OBJECT
-- 689034589
(
      subq_4.c0,
      coalesce((select student_id4 from students3)
          ,
        (select student_id from students)
          )) as c4
  from 
    (select  
          ref_17.c2 as c0, 
          ref_17.c6 as c1
        from 
          jennifer_2 as ref_17
        where EXISTS (
          select  
              ref_18.c2 as c0, 
              ref_19.c6 as c1, 
              (select ttt from students3)
                 as c2, 
              ref_19.c5 as c3, 
              ref_18.c1 as c4, 
              80 as c5, 
              (select student_id2 from students)
                 as c6, 
              ref_17.c2 as c7, 
              ref_19.c6 as c8, 
              ref_18.c4 as c9, 
              ref_19.c1 as c10, 
              (select student_id2 from students)
                 as c11, 
              ref_19.c4 as c12, 
              ref_17.c2 as c13
            from 
              jennifer_0 as ref_18
                inner join jennifer_0 as ref_19
                on (((1=1)) 
                    or (ref_18.c1 *
-- 378409503
 ref_18.c1))
            where (ref_17.c2 !=
-- 1315634022
 ref_17.c2) 
              and (((ref_17.c2 is not NULL) 
                  or (ref_19.c4 >
-- 1548348142
 ref_17.c2)) 
                and (((ref_17.c5 AND
-- 235649157
 ref_17.c2) 
                    or (EXISTS (
                      select  
                          ref_19.c2 as c0
                        from 
                          students3 as ref_20
                        where (1=1)))) 
                  and (ref_17.c2 <>
-- 1057467587
 ref_17.c2))))) as subq_4
  where nullif(subq_4.c0,
      subq_4.c0) ||
-- 406011017
 case when (subq_4.c1 AND
-- 661761152
 (select student_id from students)
            ) 
        or (subq_4.c0 >
-- 1520223205
 subq_4.c1) then ASIN
-- 2033669086
(
        subq_4.c1) else ASIN
-- 2033669086
(
        subq_4.c1) end
      
