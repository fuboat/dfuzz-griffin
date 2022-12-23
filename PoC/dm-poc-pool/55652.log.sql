WITH 
jennifer_0 AS (select  
    subq_0.c6 as c0, 
    case when subq_0.c6 is NULL then subq_0.c7 else subq_0.c7 end
       as c1, 
    subq_0.c2 as c2, 
    subq_0.c1 as c3, 
    subq_0.c6 as c4, 
    subq_0.c1 as c5, 
    (select student_id2 from students)
       as c6, 
    subq_0.c0 as c7, 
    67 as c8
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id as c6, 
          (select student_id2 from students)
             as c7
        from 
          students as ref_0
        where ref_0.student_id2 LIKE
-- 656766367
 cast(null as TEXT)) as subq_0
  where ((select student_id from students)
         is not NULL) 
    or (subq_0.c3 <
-- 1963380683
 subq_0.c5)), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c2 as c1, 
    subq_1.c1 as c2, 
    subq_1.c1 as c3, 
    subq_1.c0 as c4, 
    subq_1.c0 as c5, 
    subq_1.c2 as c6, 
    UNIX_TIMESTAMP
-- 928467798
(
      cast(subq_1.c1 as DOUBLE)) as c7, 
    subq_1.c2 as c8, 
    2 as c9, 
    subq_1.c2 as c10
  from 
    (select  
          ref_1.student_id as c0, 
          ref_1.student_id as c1, 
          case when EXISTS (
              select  
                  ref_2.student_id as c0, 
                  ref_1.student_id as c1, 
                  ref_1.student_id2 as c2, 
                  ref_2.student_id2 as c3, 
                  ref_1.student_id2 as c4, 
                  ref_2.student_id as c5, 
                  ref_1.student_id as c6, 
                  (select student_id2 from students)
                     as c7
                from 
                  students as ref_2
                where (ref_2.student_id LIKE
-- 1848764488
 ref_1.student_id2) 
                  or (ref_1.student_id is NULL)) then ref_1.student_id else ref_1.student_id end
             as c2
        from 
          students as ref_1
        where ref_1.student_id <
-- 1963380683
 ref_1.student_id) as subq_1
  where ((case when EXISTS (
            select  
                ref_3.student_id as c0, 
                ref_3.student_id2 as c1, 
                ref_3.student_id2 as c2, 
                subq_1.c1 as c3, 
                subq_1.c0 as c4, 
                subq_1.c2 as c5
              from 
                students as ref_3
              where (EXISTS (
                  select  
                      ref_3.student_id as c0, 
                      ref_3.student_id2 as c1, 
                      subq_1.c2 as c2, 
                      28 as c3, 
                      ref_3.student_id2 as c4, 
                      ref_3.student_id as c5, 
                      ref_3.student_id as c6, 
                      ref_3.student_id2 as c7, 
                      ref_3.student_id2 as c8, 
                      subq_1.c0 as c9, 
                      subq_1.c1 as c10, 
                      subq_1.c2 as c11, 
                      (select student_id from students)
                         as c12, 
                      ref_3.student_id as c13, 
                      ref_4.student_id as c14, 
                      subq_1.c2 as c15, 
                      subq_1.c0 as c16, 
                      ref_4.student_id2 as c17, 
                      ref_3.student_id as c18, 
                      (select student_id2 from students)
                         as c19, 
                      ref_3.student_id2 as c20, 
                      4 as c21, 
                      subq_1.c1 as c22, 
                      ref_4.student_id as c23, 
                      subq_1.c0 as c24
                    from 
                      students as ref_4
                    where ((subq_1.c1 !=
-- 1101902255
 subq_1.c2) 
                        and (ref_4.student_id2 is NULL)) 
                      and (EXISTS (
                        select  
                            subq_1.c2 as c0, 
                            ref_5.student_id as c1, 
                            ref_3.student_id as c2
                          from 
                            students as ref_5
                          where subq_1.c2 <
-- 1963380683
 subq_1.c1)))) 
                or (ref_3.student_id >
-- 1659933610
 cast(null as DOUBLE))) then (select student_id2 from students)
             else (select student_id2 from students)
             end
           LIKE
-- 1133480685
 subq_1.c2) 
      or (subq_1.c1 =
-- 560838779
 subq_1.c0)) 
    or (subq_1.c1 MOD
-- 193462879
 subq_1.c2))
select  
    (select student_id2 from students)
       as c0, 
    ref_7.student_id as c1
  from 
    students as ref_6
              left join students as ref_7
              on ((select student_id from students)
                     <
-- 1963380683
 ref_6.student_id)
            inner join jennifer_0 as ref_8
                left join students as ref_9
                on (ref_9.student_id !=
-- 1101902255
 ref_9.student_id)
              right join students as ref_10
                  inner join students as ref_11
                  on (ref_10.student_id = ref_11.student_id )
                inner join students as ref_12
                on (ref_12.student_id <>
-- 1683951996
 ref_11.student_id)
              on ((ref_9.student_id MOD
-- 193462879
 ref_8.c0) 
                  or (ref_10.student_id is NULL))
            on (EXISTS (
                select  
                    ref_10.student_id as c0, 
                    ref_9.student_id as c1, 
                    ref_9.student_id2 as c2, 
                    ref_10.student_id2 as c3, 
                    ref_9.student_id2 as c4, 
                    99 as c5, 
                    ref_10.student_id2 as c6, 
                    ref_13.student_id2 as c7, 
                    ref_7.student_id2 as c8, 
                    ref_9.student_id as c9, 
                    ref_6.student_id2 as c10
                  from 
                    students as ref_13
                  where (ref_10.student_id >=
-- 756459200
 ref_11.student_id) 
                    or ((ref_9.student_id ==
-- 915666051
 ref_8.c0) 
                      and ((1<>1)))))
          inner join students as ref_14
          on ((1<>1))
        right join students as ref_15
              right join jennifer_1 as ref_16
                left join students as ref_17
                on (ref_17.student_id2 LIKE
-- 656766367
 ref_17.student_id2)
              on (((((((ref_17.student_id <=
-- 732840718
 ref_17.student_id) 
                            or (ref_17.student_id2 LIKE
-- 1133480685
 ref_16.c0)) 
                          or ((select student_id2 from students)
                               LIKE
-- 1133480685
 ref_16.c1)) 
                        or (EXISTS (
                          select  
                              ref_17.student_id as c0, 
                              ref_15.student_id2 as c1
                            from 
                              students as ref_18
                            where (1=1)))) 
                      and (ref_17.student_id ==
-- 915666051
 ref_16.c8)) 
                    and ((select student_id2 from students)
                         is NULL)) 
                  and ((ref_16.c0 !=
-- 1101902255
 ref_16.c4) 
                    and (ref_16.c4 <>
-- 1683951996
 cast(null as DOUBLE))))
            inner join students as ref_19
            on ((1=1))
          inner join students as ref_20
            inner join jennifer_1 as ref_21
              right join students as ref_22
              on (((1=1)) 
                  or (ref_21.c2 is NULL))
            on (ref_22.student_id LIKE
-- 1848764488
 ref_20.student_id2)
          on ((1<>1))
        on ((ref_8.c7 LIKE
-- 790685205
 ref_21.c0) 
            and (ref_17.student_id is not NULL))
      inner join jennifer_0 as ref_23
      on (ref_21.c5 <=
-- 732840718
 ref_15.student_id)
  where (ref_22.student_id >
-- 1659933610
 ref_23.c7) 
    or ((ref_23.c1 LIKE
-- 1133480685
 ref_8.c0) 
      and (EXISTS (
        select  
            ref_19.student_id as c0, 
            ref_11.student_id2 as c1, 
            ref_6.student_id2 as c2, 
            ref_11.student_id2 as c3, 
            ref_9.student_id2 as c4, 
            ref_8.c8 as c5
          from 
            students as ref_24
          where ref_24.student_id MOD
-- 193462879
 ref_24.student_id)))
