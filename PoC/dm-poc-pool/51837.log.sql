WITH 
jennifer_0 AS (select  
    cast(coalesce(subq_0.c0,
      subq_0.c0) as TEXT) as c0, 
    subq_0.c0 as c1, 
    RAND
-- 686870873
(
      cast(cast(null as DOUBLE) as DOUBLE)) as c2
  from 
    (select  
          ref_0.student_id2 as c0
        from 
          students as ref_0
        where ref_0.student_id >
-- 820164213
 ref_0.student_id) as subq_0
  where subq_0.c0 is not NULL), 

jennifer_1 AS (select  
    subq_1.c2 as c0, 
    (select student_id from students)
       as c1, 
    subq_1.c1 as c2, 
    (select student_id from students)
       as c3, 
    subq_1.c0 as c4, 
    subq_1.c2 as c5
  from 
    (select  
          ref_7.student_id as c0, 
          ref_5.student_id as c1, 
          ref_7.student_id as c2, 
          ref_7.student_id as c3
        from 
          students as ref_1
              inner join students as ref_2
                left join students as ref_3
                on (EXISTS (
                    select  
                        ref_4.student_id as c0, 
                        ref_3.student_id as c1, 
                        ref_2.student_id2 as c2, 
                        ref_4.student_id2 as c3, 
                        ref_3.student_id2 as c4, 
                        ref_4.student_id2 as c5
                      from 
                        students as ref_4
                      where ((1<>1)) 
                        or ((1<>1))))
              on (ref_1.student_id = ref_3.student_id )
            inner join students as ref_5
                right join students as ref_6
                on (ref_6.student_id MOD
-- 147489676
 ref_5.student_id)
              left join students as ref_7
              on (ref_7.student_id2 is NULL)
            on (ref_3.student_id MOD
-- 147489676
 ref_5.student_id)
        where ref_7.student_id !=
-- 472915135
 cast(coalesce((select student_id from students)
              ,
            ref_3.student_id) as DOUBLE)) as subq_1
  where cast(coalesce(subq_1.c0,
      subq_1.c2) as DOUBLE) is NULL), 

jennifer_2 AS (select  
    subq_2.c0 as c0, 
    subq_2.c13 as c1, 
    subq_2.c11 as c2, 
    74 as c3
  from 
    (select  
          ref_8.student_id2 as c0, 
          ref_8.student_id as c1, 
          ref_8.student_id2 as c2, 
          47 as c3, 
          ref_8.student_id as c4, 
          ref_8.student_id2 as c5, 
          ref_8.student_id as c6, 
          ref_8.student_id as c7, 
          case when ref_8.student_id >=
-- 277228203
 ref_8.student_id then ref_8.student_id else ref_8.student_id end
             as c8, 
          ref_8.student_id2 as c9, 
          ref_8.student_id2 as c10, 
          ref_8.student_id as c11, 
          ref_8.student_id as c12, 
          ref_8.student_id as c13
        from 
          students as ref_8
        where ref_8.student_id >
-- 820164213
 ref_8.student_id) as subq_2
  where subq_2.c6 !=
-- 472915135
 cast(nullif(subq_2.c1,
      cast(nullif(subq_2.c4,
        subq_2.c4) as DOUBLE)) as DOUBLE)), 

jennifer_3 AS (select  
    subq_3.c1 as c0, 
    RTRIM
-- 546935545
(
      cast((select student_id2 from students)
         as TEXT)) as c1, 
    case when subq_3.c0 is NULL then subq_3.c1 else subq_3.c1 end
       as c2, 
    subq_3.c5 as c3, 
    subq_3.c2 as c4, 
    subq_3.c2 as c5, 
    subq_3.c4 as c6
  from 
    (select  
          ref_11.student_id as c0, 
          ref_10.student_id2 as c1, 
          84 as c2, 
          ref_9.student_id2 as c3, 
          ref_9.student_id2 as c4, 
          ref_11.student_id as c5, 
          ref_11.student_id2 as c6
        from 
          students as ref_9
            right join students as ref_10
              inner join students as ref_11
              on (ref_10.student_id !=
-- 472915135
 ref_11.student_id)
            on ((ref_11.student_id2 is NULL) 
                and (ref_10.student_id LIKE
-- 111991341
 cast(null as TEXT)))
        where ref_10.student_id is not NULL) as subq_3
  where EXISTS (
    select  
        subq_3.c1 as c0, 
        subq_3.c3 as c1, 
        subq_3.c4 as c2, 
        subq_4.c0 as c3, 
        subq_3.c2 as c4, 
        subq_4.c1 as c5, 
        subq_4.c1 as c6, 
        subq_3.c0 as c7, 
        subq_3.c6 as c8, 
        subq_4.c0 as c9, 
        subq_4.c1 as c10, 
        subq_3.c3 as c11, 
        subq_4.c1 as c12, 
        subq_4.c1 as c13, 
        subq_4.c0 as c14, 
        subq_3.c3 as c15, 
        subq_4.c1 as c16, 
        subq_3.c2 as c17, 
        subq_4.c1 as c18, 
        subq_3.c2 as c19, 
        subq_3.c0 as c20, 
        subq_3.c6 as c21, 
        subq_4.c1 as c22, 
        cast(coalesce(subq_3.c6,
          subq_3.c6) as TEXT) as c23, 
        subq_3.c2 as c24, 
        subq_4.c0 as c25, 
        case when subq_3.c5 =
-- 1414742854
 subq_3.c5 then subq_3.c4 else subq_3.c4 end
           as c26
      from 
        (select  
              ref_14.student_id as c0, 
              subq_3.c1 as c1
            from 
              students as ref_14
            where (1=1)) as subq_4
      where subq_3.c0 <
-- 223402969
 subq_3.c5)), 

jennifer_4 AS (select  
    (select student_id2 from students)
       as c0, 
    subq_5.c1 as c1, 
    subq_5.c1 as c2
  from 
    (select  
          case when EXISTS (
              select  
                  ref_16.student_id as c0
                from 
                  students as ref_16
                where ref_15.student_id LIKE
-- 73872212
 ref_15.student_id) then ref_15.student_id2 else ref_15.student_id2 end
             as c0, 
          ref_15.student_id2 as c1
        from 
          students as ref_15
        where ref_15.student_id <>
-- 657956909
 (select student_id from students)
            ) as subq_5
  where subq_5.c1 LIKE
-- 1674199113
 case when case when (select student_id from students)
               <=
-- 34738304
 (select student_id from students)
               then case when subq_5.c0 is NULL then (select student_id from students)
               else (select student_id from students)
               end
             else case when subq_5.c0 is NULL then (select student_id from students)
               else (select student_id from students)
               end
             end
           =
-- 1414742854
 (select student_id from students)
           then case when EXISTS (
          select  
              subq_5.c0 as c0, 
              ref_18.student_id2 as c1, 
              ref_17.student_id2 as c2, 
              ref_18.student_id as c3, 
              ref_18.student_id as c4
            from 
              students as ref_17
                inner join students as ref_18
                on (59 is not NULL)
            where ref_18.student_id >=
-- 277228203
 ref_18.student_id) then (select student_id from students)
           else (select student_id from students)
           end
         else case when EXISTS (
          select  
              subq_5.c0 as c0, 
              ref_18.student_id2 as c1, 
              ref_17.student_id2 as c2, 
              ref_18.student_id as c3, 
              ref_18.student_id as c4
            from 
              students as ref_17
                inner join students as ref_18
                on (59 is not NULL)
            where ref_18.student_id >=
-- 277228203
 ref_18.student_id) then (select student_id from students)
           else (select student_id from students)
           end
         end
      )
select  
    subq_6.c0 as c0
  from 
    (select  
            ref_21.student_id2 as c0, 
            ref_19.c0 as c1, 
            ref_20.c3 as c2, 
            ref_19.c2 as c3
          from 
            jennifer_4 as ref_19
                inner join jennifer_2 as ref_20
                  left join students as ref_21
                  on ((1<>1))
                on (ref_21.student_id >=
-- 277228203
 ref_21.student_id)
              inner join jennifer_4 as ref_22
              on ((ref_20.c1 LIKE
-- 73872212
 ref_21.student_id) 
                  or ((1<>1)))
          where ref_21.student_id <
-- 223402969
 ref_20.c2) as subq_6
      left join jennifer_0 as ref_23
      on (((1=1)) 
          or (subq_6.c3 LIKE
-- 207505273
 ref_23.c0))
  where subq_6.c1 is not NULL
