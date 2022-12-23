WITH 
jennifer_0 AS (select  
    subq_0.c3 as c0, 
    54 as c1
  from 
    (select  
          75 as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id as c3, 
          13 as c4
        from 
          students as ref_0
        where ref_0.student_id2 =
-- 1156541312
 case when (ref_0.student_id MOD
-- 241909610
 ref_0.student_id2) 
              and (ref_0.student_id2 <>
-- 1386418627
 ref_0.student_id2) then ref_0.student_id2 else ref_0.student_id2 end
            ) as subq_0
  where ((1=1)) 
    and (subq_0.c4 is NULL)), 

jennifer_1 AS (select  
    subq_1.c2 as c0
  from 
    (select  
          ref_1.xxxxxxxx as c0, 
          ref_1.xxxxxxxx as c1, 
          case when EXISTS (
              select  
                  ref_2.student_id as c0
                from 
                  students as ref_2
                where ((1<>1)) 
                  and ((ref_2.student_id MOD
-- 241909610
 ref_2.student_id) 
                    or (ref_2.student_id LIKE
-- 1112720090
 cast(null as TEXT)))) then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
             as c2, 
          ref_1.xxxxxxxx as c3, 
          ref_1.xxxxxxxx as c4, 
          ref_1.xxxxxxxx as c5, 
          ref_1.xxxxxxxx as c6, 
          ref_1.xxxxxxxx as c7
        from 
          students3 as ref_1
        where (select student_id from students)
             <=
-- 1281830857
 (select student_id from students)
            ) as subq_1
  where (subq_1.c7 is NULL) 
    and ((EXISTS (
        select  
            57 as c0
          from 
            students3 as ref_3
              left join students3 as ref_4
              on ((1<>1))
          where (select student_id from students)
               <=
-- 1281830857
 (select student_id from students)
              )) 
      or ((((select student_id from students)
               >
-- 1243439214
 (select student_id from students)
              ) 
          or (subq_1.c4 is not NULL)) 
        and (EXISTS (
          select  
              subq_1.c6 as c0, 
              (select xxxxxxxx from students3)
                 as c1, 
              subq_1.c1 as c2, 
              ref_5.student_id3 as c3, 
              ref_5.student_id as c4, 
              subq_1.c1 as c5, 
              (select xxxxxxxx from students3)
                 as c6, 
              ref_5.student_id as c7, 
              subq_1.c1 as c8, 
              subq_1.c0 as c9, 
              ref_5.student_id2 as c10, 
              ref_5.student_id2 as c11, 
              subq_1.c7 as c12, 
              subq_1.c0 as c13, 
              subq_1.c2 as c14, 
              ref_5.student_id as c15, 
              ref_5.student_id3 as c16, 
              subq_1.c5 as c17, 
              subq_1.c2 as c18, 
              subq_1.c3 as c19, 
              ref_5.student_id3 as c20, 
              subq_1.c4 as c21, 
              subq_1.c7 as c22, 
              ref_5.student_id2 as c23, 
              56 as c24, 
              subq_1.c2 as c25
            from 
              students as ref_5
            where ref_5.student_id >=
-- 70788355
 ref_5.student_id3))))), 

jennifer_2 AS (select  
    subq_2.c2 as c0, 
    (select xxxxxxxx from students3)
       as c1, 
    20 as c2, 
    ref_7.xxxxxxxx as c3, 
    TRUNCATE
-- 222028828
(
      cast(subq_2.c0 as INT),
      cast(subq_2.c0 as INT)) as c4, 
    subq_3.c1 as c5
  from 
    (select  
            79 as c0, 
            ref_6.xxxxxxxx as c1, 
            ref_6.xxxxxxxx as c2, 
            ref_6.xxxxxxxx as c3, 
            ref_6.xxxxxxxx as c4
          from 
            students3 as ref_6
          where (select student_id from students)
               !=
-- 1708302647
 44) as subq_2
      inner join students3 as ref_7
        right join (select  
              ref_8.xxxxxxxx as c0, 
              ref_9.xxxxxxxx as c1
            from 
              students3 as ref_8
                inner join students3 as ref_9
                on (ref_8.xxxxxxxx is not NULL)
            where (1<>1)) as subq_3
        on (ref_7.xxxxxxxx is not NULL)
      on (ref_7.xxxxxxxx LIKE
-- 1788014412
 subq_2.c0)
  where subq_2.c4 is NULL)
select  
    ref_10.student_id as c0
  from 
    students as ref_10
              inner join jennifer_2 as ref_11
                inner join jennifer_0 as ref_12
                on (ref_11.c4 = ref_12.c0 )
              on (EXISTS (
                  select  
                      ref_13.c0 as c0
                    from 
                      jennifer_1 as ref_13
                    where (1=1)))
            inner join students as ref_14
            on (ref_10.student_id3 = ref_14.student_id )
          right join students as ref_15
          on (ref_11.c5 is NULL)
        inner join jennifer_2 as ref_16
          right join (select  
                ref_17.student_id as c0, 
                ref_17.student_id3 as c1, 
                ref_17.student_id2 as c2, 
                ref_17.student_id3 as c3
              from 
                students as ref_17
              where ref_17.student_id3 is NULL) as subq_4
          on (subq_4.c3 <
-- 1314218593
 subq_4.c3)
        on (EXISTS (
            select  
                ref_15.student_id as c0
              from 
                students as ref_18
              where ref_16.c4 <=
-- 1281830857
 ref_15.student_id))
      right join jennifer_1 as ref_19
        left join students as ref_20
          inner join students as ref_21
            left join students as ref_22
            on (ref_21.student_id3 >
-- 1243439214
 ref_21.student_id)
          on (ref_20.student_id3 is not NULL)
        on (ref_19.c0 is NULL)
      on (subq_4.c1 = ref_20.student_id )
  where EXISTS (
    select  
        ref_11.c0 as c0, 
        ref_23.xxxxxxxx as c1, 
        ref_14.student_id2 as c2
      from 
        students3 as ref_23
      where (ref_15.student_id3 is not NULL) 
        and ((ref_19.c0 is NULL) 
          or (subq_4.c3 !=
-- 1708302647
 ref_16.c2)))
