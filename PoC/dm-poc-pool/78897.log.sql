WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c1 as c1, 
    subq_0.c0 as c2, 
    subq_0.c1 as c3, 
    subq_0.c1 as c4, 
    (select student_id from students)
       as c5, 
    subq_0.c1 as c6, 
    (select student_id from students)
       as c7, 
    subq_0.c0 as c8, 
    subq_0.c2 as c9, 
    case when subq_0.c2 <=
-- 1434322197
 subq_0.c2 then subq_0.c0 else subq_0.c0 end
       as c10, 
    subq_0.c2 as c11, 
    subq_0.c0 as c12, 
    subq_0.c1 as c13, 
    subq_0.c1 as c14
  from 
    (select  
          ref_1.student_id2 as c0, 
          ref_3.student_id2 as c1, 
          case when EXISTS (
              select  
                  ref_3.student_id as c0, 
                  ref_1.student_id as c1, 
                  ref_3.student_id as c2, 
                  ref_4.student_id as c3, 
                  (select student_id from students)
                     as c4, 
                  ref_4.student_id as c5, 
                  ref_3.student_id as c6, 
                  ref_3.student_id2 as c7, 
                  ref_3.student_id as c8
                from 
                  students as ref_4
                where ((ref_4.student_id2 LIKE
-- 332238283
 ref_0.student_id) 
                    and (ref_2.student_id LIKE
-- 415522325
 ref_4.student_id)) 
                  or ((ref_1.student_id !=
-- 242588954
 ref_1.student_id) 
                    or (ref_0.student_id =
-- 1779289672
 ref_0.student_id))) then ref_2.student_id else ref_2.student_id end
             as c2
        from 
          students as ref_0
            right join students as ref_1
              inner join students as ref_2
                inner join students as ref_3
                on (45 is not NULL)
              on (ref_1.student_id = ref_3.student_id )
            on (ref_0.student_id MOD
-- 695466127
 ref_2.student_id)
        where ref_3.student_id is NULL) as subq_0
  where ((((subq_0.c2 LIKE
-- 1799560997
 subq_0.c0) 
          or (subq_0.c1 is NULL)) 
        or ((subq_0.c2 is not NULL) 
          or (((subq_0.c1 is not NULL) 
              and ((subq_0.c2 =
-- 1779289672
 subq_0.c2) 
                or (subq_0.c0 LIKE
-- 332238283
 subq_0.c2))) 
            and (subq_0.c2 >
-- 1528806445
 subq_0.c2)))) 
      and ((EXISTS (
          select  
              subq_0.c0 as c0, 
              ref_5.student_id2 as c1, 
              subq_0.c0 as c2, 
              ref_5.student_id as c3
            from 
              students as ref_5
            where (subq_0.c2 <=
-- 1434322197
 ref_5.student_id) 
              or ((subq_0.c2 LIKE
-- 1799560997
 subq_0.c0) 
                or (EXISTS (
                  select  
                      ref_5.student_id as c0
                    from 
                      students as ref_6
                    where (ref_5.student_id ==
-- 1916250774
 subq_0.c2) 
                      or (((select student_id from students)
                             >=
-- 870305000
 ref_5.student_id) 
                        or (ref_5.student_id is not NULL))))))) 
        or (subq_0.c2 <>
-- 1000372555
 subq_0.c2))) 
    or (subq_0.c1 LIKE
-- 332238283
 subq_0.c2)), 

jennifer_1 AS (select  
    ref_7.student_id2 as c0, 
    ref_7.student_id2 as c1, 
    ref_7.student_id as c2, 
    ref_7.student_id as c3, 
    ref_7.student_id as c4, 
    case when ref_7.student_id2 LIKE
-- 1446648412
 ref_7.student_id2 then ref_7.student_id else ref_7.student_id end
       as c5, 
    (select student_id2 from students)
       as c6, 
    UPPER
-- 44804919
(
      cast(ref_7.student_id as DOUBLE)) as c7, 
    ref_7.student_id as c8, 
    ref_7.student_id as c9, 
    ref_7.student_id2 as c10, 
    ref_7.student_id as c11, 
    ref_7.student_id2 as c12
  from 
    students as ref_7
  where ref_7.student_id >
-- 1528806445
 RTRIM
-- 877068972
(
      cast(ref_7.student_id2 as TEXT),
      cast(ref_7.student_id2 as TEXT))), 

jennifer_2 AS (select  
    cast(coalesce(subq_1.c0,
      subq_1.c0) as TEXT) as c0
  from 
    (select  
          ref_8.student_id2 as c0, 
          ref_8.student_id as c1
        from 
          students as ref_8
        where ref_8.student_id <=
-- 1434322197
 ref_8.student_id) as subq_1
  where subq_1.c0 is NULL), 

jennifer_3 AS (select  
    subq_2.c3 as c0, 
    subq_2.c4 as c1, 
    subq_2.c2 as c2, 
    REPLACE
-- 240959156
(
      cast(subq_2.c0 as TEXT),
      cast(subq_2.c0 as TEXT)) as c3
  from 
    (select  
          ref_11.student_id2 as c0, 
          ref_11.student_id2 as c1, 
          ref_9.student_id as c2, 
          ref_9.student_id2 as c3, 
          ref_11.student_id as c4, 
          ref_10.student_id2 as c5
        from 
          students as ref_9
              right join students as ref_10
              on (ref_9.student_id >
-- 1528806445
 (select student_id from students)
                    )
            right join students as ref_11
            on (ref_9.student_id <>
-- 1000372555
 ref_10.student_id)
        where ref_9.student_id !=
-- 242588954
 ref_11.student_id) as subq_2
  where ((1<>1)) 
    and (subq_2.c2 !=
-- 242588954
 subq_2.c4)), 

jennifer_4 AS (select  
    ref_15.student_id2 as c0, 
    ref_18.student_id2 as c1, 
    ref_15.student_id2 as c2, 
    18 as c3, 
    ref_18.student_id2 as c4, 
    subq_3.c2 as c5
  from 
    students as ref_12
          left join (select  
                ref_13.student_id2 as c0, 
                ref_13.student_id2 as c1, 
                ref_13.student_id as c2, 
                ref_13.student_id2 as c3, 
                ref_13.student_id as c4, 
                ref_13.student_id as c5, 
                (select student_id2 from students)
                   as c6, 
                ref_13.student_id2 as c7, 
                ref_13.student_id as c8, 
                ref_13.student_id2 as c9, 
                ref_13.student_id2 as c10, 
                ref_13.student_id as c11
              from 
                students as ref_13
              where ref_13.student_id2 LIKE
-- 1446648412
 ref_13.student_id2) as subq_3
          on ((1<>1))
        inner join students as ref_14
            inner join students as ref_15
              right join students as ref_16
              on (ref_16.student_id >=
-- 870305000
 ref_16.student_id)
            on (ref_14.student_id = ref_16.student_id )
          inner join students as ref_17
              inner join students as ref_18
              on ((1<>1))
            inner join students as ref_19
            on (ref_19.student_id MOD
-- 695466127
 ref_19.student_id)
          on ((select student_id from students)
                 =
-- 1779289672
 (select student_id from students)
                )
        on ((ref_19.student_id >
-- 1528806445
 ref_14.student_id) 
            or ((1=1)))
      inner join (select  
            ref_21.student_id2 as c0, 
            ref_23.student_id as c1, 
            ref_23.student_id as c2, 
            ref_20.student_id as c3, 
            ref_23.student_id as c4, 
            ref_22.student_id as c5, 
            ref_22.student_id2 as c6, 
            ref_22.student_id2 as c7, 
            (select student_id from students)
               as c8, 
            ref_22.student_id as c9
          from 
            students as ref_20
              right join students as ref_21
                left join students as ref_22
                  left join students as ref_23
                  on ((1=1))
                on (((ref_22.student_id LIKE
-- 1799560997
 ref_23.student_id2) 
                      and ((ref_22.student_id !=
-- 242588954
 ref_22.student_id) 
                        or (ref_22.student_id2 is not NULL))) 
                    or ((ref_21.student_id MOD
-- 695466127
 ref_22.student_id) 
                      and (ref_23.student_id <
-- 1151297278
 ref_23.student_id)))
              on (ref_23.student_id2 is not NULL)
          where ref_20.student_id LIKE
-- 1799560997
 ref_20.student_id2) as subq_4
      on (subq_4.c1 ==
-- 1916250774
 subq_3.c11)
  where (subq_4.c4 ==
-- 1916250774
 subq_4.c2) 
    or (ref_15.student_id is not NULL)), 

jennifer_5 AS (select  
    subq_5.c2 as c0
  from 
    students as ref_24
      inner join students as ref_25
              inner join students as ref_26
              on (ref_25.student_id LIKE
-- 415522325
 ref_25.student_id)
            right join students as ref_27
              inner join students as ref_28
              on ((ref_27.student_id <>
-- 1000372555
 ref_27.student_id) 
                  or (cast(null as TEXT) LIKE
-- 332238283
 ref_28.student_id))
            on (ref_28.student_id ==
-- 1916250774
 ref_28.student_id)
          left join students as ref_29
            inner join students as ref_30
            on (ref_29.student_id is not NULL)
          on (EXISTS (
              select  
                  ref_28.student_id2 as c0, 
                  (select student_id2 from students)
                     as c1, 
                  ref_25.student_id2 as c2
                from 
                  students as ref_31
                where (ref_29.student_id >=
-- 870305000
 ref_28.student_id) 
                  and ((ref_27.student_id2 is not NULL) 
                    or (ref_27.student_id LIKE
-- 415522325
 ref_27.student_id))))
        inner join (select  
              ref_32.student_id as c0, 
              ref_32.student_id as c1, 
              ref_32.student_id as c2
            from 
              students as ref_32
            where (((1=1)) 
                or (ref_32.student_id =
-- 1779289672
 ref_32.student_id)) 
              or (ref_32.student_id LIKE
-- 1799560997
 ref_32.student_id2)) as subq_5
        on (EXISTS (
            select  
                ref_33.student_id2 as c0, 
                ref_33.student_id2 as c1, 
                ref_27.student_id as c2, 
                ref_27.student_id2 as c3
              from 
                students as ref_33
              where ref_29.student_id2 is NULL))
      on (ref_27.student_id MOD
-- 695466127
 ref_28.student_id)
  where subq_5.c2 LIKE
-- 1799560997
 ref_27.student_id2)
select  
    subq_7.c0 as c0
  from 
    jennifer_3 as ref_34
                left join students as ref_35
                on ((EXISTS (
                      select  
                          ref_34.c1 as c0, 
                          ref_34.c0 as c1
                        from 
                          students as ref_36
                        where EXISTS (
                          select  
                              ref_36.student_id as c0, 
                              ref_35.student_id2 as c1, 
                              ref_36.student_id as c2, 
                              10 as c3, 
                              ref_36.student_id as c4
                            from 
                              students as ref_37
                            where ref_35.student_id2 LIKE
-- 1446648412
 ref_34.c3))) 
                    or (ref_35.student_id2 LIKE
-- 332238283
 ref_34.c1))
              left join jennifer_0 as ref_38
              on (ref_34.c1 ==
-- 1916250774
 ref_38.c11)
            inner join jennifer_1 as ref_39
            on ((select student_id from students)
                   !=
-- 242588954
 ref_39.c3)
          inner join (select  
                ref_40.c0 as c0, 
                ref_40.c0 as c1, 
                ref_40.c0 as c2
              from 
                jennifer_2 as ref_40
              where ref_40.c0 is not NULL) as subq_6
          on (ref_38.c11 ==
-- 1916250774
 ref_38.c7)
        inner join (select  
              ref_41.c10 as c0, 
              ref_41.c5 as c1, 
              ref_41.c8 as c2, 
              (select student_id from students)
                 as c3, 
              ref_41.c0 as c4, 
              ref_41.c6 as c5
            from 
              jennifer_1 as ref_41
            where (ref_41.c9 is NULL) 
              or (ref_41.c8 LIKE
-- 1799560997
 ref_41.c0)) as subq_7
        on (subq_7.c4 is not NULL)
      inner join students as ref_42
      on (cast(null as DOUBLE) MOD
-- 695466127
 cast(null as DOUBLE))
  where ref_34.c0 LIKE
-- 332238283
 subq_7.c2
