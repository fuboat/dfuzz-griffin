WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c1 as c1, 
    subq_0.c1 as c2, 
    CONCAT
-- 455493854
(
      cast(ISNULL
-- 1246249395
(
        cast(subq_0.c0 as DOUBLE)) as DOUBLE),
      cast(case when cast(null as DOUBLE) LIKE
-- 792389733
 subq_0.c0 then (select student_id2 from students)
           else (select student_id2 from students)
           end
         as TEXT)) as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5
  from 
    (select  
          ref_1.student_id as c0, 
          ref_0.student_id as c1
        from 
          students as ref_0
            left join students as ref_1
            on ((((ref_1.student_id !=
-- 2019271173
 ref_0.student_id) 
                    and (ref_0.student_id >
-- 851778017
 ref_0.student_id)) 
                  or (ref_1.student_id2 LIKE
-- 880289773
 ref_0.student_id)) 
                and (cast(null as DOUBLE) MOD
-- 1566127179
 ref_1.student_id))
        where EXISTS (
          select  
              ref_2.student_id2 as c0, 
              ref_2.student_id2 as c1, 
              ref_2.student_id as c2, 
              ref_1.student_id as c3
            from 
              students as ref_2
            where (1<>1))) as subq_0
  where subq_0.c1 LIKE
-- 792389733
 (select student_id from students)
      ), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c2 as c1
  from 
    (select  
          ref_4.student_id as c0, 
          case when (ref_4.student_id is NULL) 
              and ((ref_4.student_id <=
-- 1065066623
 ref_4.student_id) 
                or ((ref_4.student_id >
-- 851778017
 ref_4.student_id) 
                  and (EXISTS (
                    select  
                        ref_5.student_id as c0, 
                        ref_4.student_id as c1, 
                        ref_5.student_id as c2, 
                        ref_4.student_id as c3
                      from 
                        students as ref_5
                      where (ref_4.student_id MOD
-- 1566127179
 ref_4.student_id) 
                        or (EXISTS (
                          select  
                              ref_4.student_id as c0, 
                              ref_6.student_id2 as c1, 
                              ref_6.student_id2 as c2
                            from 
                              students as ref_6
                            where EXISTS (
                              select  
                                  ref_7.student_id2 as c0, 
                                  ref_6.student_id as c1, 
                                  ref_7.student_id2 as c2, 
                                  ref_7.student_id2 as c3, 
                                  ref_5.student_id as c4, 
                                  ref_6.student_id2 as c5, 
                                  ref_5.student_id2 as c6, 
                                  ref_7.student_id2 as c7
                                from 
                                  students as ref_7
                                where ref_7.student_id2 is NULL))))))) then ref_4.student_id2 else ref_4.student_id2 end
             as c1, 
          case when EXISTS (
              select  
                  ref_4.student_id2 as c0, 
                  ref_4.student_id as c1, 
                  ref_4.student_id as c2, 
                  ref_8.student_id as c3
                from 
                  students as ref_8
                where cast(null as TEXT) LIKE
-- 880289773
 ref_4.student_id) then ref_4.student_id else ref_4.student_id end
             as c2
        from 
          students as ref_4
        where ref_4.student_id2 is NULL) as subq_1
  where (subq_1.c2 >
-- 851778017
 subq_1.c2) 
    and ((subq_1.c0 <=
-- 1065066623
 subq_1.c2) 
      and (subq_1.c2 is NULL)))
select  
    ref_12.c4 as c0, 
    ref_13.student_id2 as c1, 
    ref_11.student_id2 as c2, 
    ref_17.c0 as c3, 
    ref_12.c0 as c4, 
    ref_14.student_id2 as c5, 
    ref_15.student_id2 as c6, 
    ref_10.student_id as c7
  from 
    students as ref_9
          right join students as ref_10
              left join students as ref_11
              on (ref_10.student_id2 LIKE
-- 1891766632
 ref_11.student_id2)
            right join jennifer_0 as ref_12
            on (ref_12.c4 =
-- 24798203
 ref_12.c5)
          on (ref_10.student_id2 is not NULL)
        left join students as ref_13
            right join students as ref_14
            on (ref_14.student_id MOD
-- 1566127179
 ref_14.student_id)
          inner join students as ref_15
            right join students as ref_16
              left join jennifer_1 as ref_17
              on ((1<>1))
            on ((ref_15.student_id <>
-- 1068250649
 ref_15.student_id) 
                and ((1<>1)))
          on (ref_13.student_id = ref_17.c0 )
        on (ref_10.student_id <=
-- 1065066623
 ref_16.student_id)
      inner join (select  
            ref_18.student_id2 as c0, 
            ref_19.student_id2 as c1, 
            ref_18.student_id2 as c2, 
            (select student_id from students)
               as c3, 
            ref_18.student_id2 as c4, 
            ref_18.student_id as c5, 
            ref_18.student_id2 as c6, 
            ref_19.student_id as c7, 
            ref_20.student_id2 as c8, 
            (select student_id from students)
               as c9, 
            78 as c10, 
            ref_20.student_id as c11, 
            ref_18.student_id2 as c12, 
            ref_18.student_id as c13, 
            ref_20.student_id as c14
          from 
            students as ref_18
              left join students as ref_19
                right join students as ref_20
                on (((1<>1)) 
                    and ((EXISTS (
                        select  
                            ref_20.student_id as c0, 
                            ref_20.student_id2 as c1, 
                            ref_21.c0 as c2, 
                            ref_19.student_id as c3
                          from 
                            jennifer_1 as ref_21
                          where (ref_19.student_id <
-- 878262431
 (select student_id from students)
                                ) 
                            or ((1=1)))) 
                      or (ref_19.student_id ==
-- 693856841
 ref_20.student_id)))
              on ((1=1))
          where (1<>1)) as subq_2
      on ((1=1))
  where subq_2.c7 >=
-- 242138651
 ref_14.student_id
