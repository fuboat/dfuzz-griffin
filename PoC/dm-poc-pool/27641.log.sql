WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.xxxxxxxx as c0
                from 
                  students3 as ref_1
                where 90 LIKE
-- 458537497
 ref_0.student_id) then ref_0.student_id3 else ref_0.student_id3 end
             as c0
        from 
          students as ref_0
        where ref_0.student_id3 >
-- 1198588391
 ref_0.student_id3) as subq_0
  where case when EXISTS (
        select  
            ref_2.xxxxxxxx as c0, 
            ref_2.xxxxxxxx as c1, 
            ref_3.student_id3 as c2
          from 
            students3 as ref_2
              inner join students as ref_3
              on (ref_3.student_id3 >
-- 1198588391
 ref_3.student_id3)
          where (ref_3.student_id3 <
-- 523544334
 subq_0.c0) 
            or ((ref_3.student_id3 ==
-- 1057672633
 (select student_id from students)
                  ) 
              or ((EXISTS (
                  select  
                      ref_3.student_id as c0, 
                      ref_2.xxxxxxxx as c1, 
                      ref_2.xxxxxxxx as c2, 
                      ref_4.student_id2 as c3
                    from 
                      students as ref_4
                    where (((select xxxxxxxx from students3)
                             is NULL) 
                        or ((ref_3.student_id is NULL) 
                          or (ref_3.student_id3 <=
-- 124298522
 ref_4.student_id2))) 
                      or ((1=1)))) 
                and (subq_0.c0 is not NULL)))) then subq_0.c0 else subq_0.c0 end
       !=
-- 411589867
 subq_0.c0), 

jennifer_1 AS (select  
    subq_1.c0 as c0
  from 
    (select  
          ref_6.student_id2 as c0, 
          ref_5.xxxxxxxx as c1, 
          ref_6.student_id2 as c2
        from 
          students3 as ref_5
            inner join students as ref_6
            on (ref_6.student_id2 LIKE
-- 1980151787
 ref_5.xxxxxxxx)
        where (ref_6.student_id3 LIKE
-- 1980151787
 cast(null as TEXT)) 
          and (ref_5.xxxxxxxx LIKE
-- 179064309
 ref_6.student_id)) as subq_1
  where subq_1.c0 >
-- 1198588391
 subq_1.c2), 

jennifer_2 AS (select  
    subq_2.c4 as c0, 
    subq_2.c17 as c1, 
    subq_2.c11 as c2, 
    case when subq_2.c13 LIKE
-- 179064309
 subq_2.c6 then case when subq_2.c0 ==
-- 1057672633
 subq_2.c1 then subq_2.c10 else subq_2.c10 end
         else case when subq_2.c0 ==
-- 1057672633
 subq_2.c1 then subq_2.c10 else subq_2.c10 end
         end
       as c3, 
    subq_2.c1 as c4, 
    subq_2.c15 as c5, 
    subq_2.c13 as c6, 
    subq_2.c1 as c7, 
    subq_2.c15 as c8, 
    subq_2.c21 as c9, 
    subq_2.c3 as c10
  from 
    (select  
          ref_7.student_id2 as c0, 
          ref_7.student_id3 as c1, 
          (select student_id from students)
             as c2, 
          ref_7.student_id3 as c3, 
          ref_7.student_id2 as c4, 
          ref_7.student_id2 as c5, 
          ref_7.student_id as c6, 
          REVERSE
-- 1989376720
(
            cast(ref_7.student_id2 as INT)) as c7, 
          ref_7.student_id3 as c8, 
          ref_7.student_id2 as c9, 
          ref_7.student_id2 as c10, 
          ref_7.student_id as c11, 
          ref_7.student_id2 as c12, 
          LTRIM
-- 1975324715
(
            cast(cast(null as TEXT) as TEXT)) as c13, 
          ref_7.student_id3 as c14, 
          ref_7.student_id as c15, 
          ref_7.student_id as c16, 
          ref_7.student_id3 as c17, 
          (select xxxxxxxx from students3)
             as c18, 
          ref_7.student_id as c19, 
          ref_7.student_id2 as c20, 
          (select xxxxxxxx from students3)
             as c21
        from 
          students as ref_7
        where (1=1)) as subq_2
  where (subq_2.c0 ==
-- 1057672633
 subq_2.c19) 
    or (subq_2.c21 LIKE
-- 517188528
 subq_2.c21)), 

jennifer_3 AS (select  
    ref_16.xxxxxxxx as c0, 
    ref_15.xxxxxxxx as c1, 
    ref_13.xxxxxxxx as c2, 
    ref_8.student_id as c3, 
    ref_12.xxxxxxxx as c4, 
    ref_13.xxxxxxxx as c5
  from 
    students as ref_8
          left join students3 as ref_9
            inner join students as ref_10
              right join students3 as ref_11
              on (ref_10.student_id2 <>
-- 798474762
 ref_10.student_id)
            on (ref_10.student_id2 !=
-- 411589867
 ref_10.student_id)
          on (ref_8.student_id3 LIKE
-- 1980151787
 (select xxxxxxxx from students3)
                )
        right join students3 as ref_12
        on ((1=1))
      right join students3 as ref_13
        left join students3 as ref_14
          inner join students3 as ref_15
              inner join students3 as ref_16
              on (90 >=
-- 170905985
 42)
            inner join students as ref_17
            on (((ref_17.student_id MOD
-- 1882954411
 ref_17.student_id3) 
                  or (ref_15.xxxxxxxx is NULL)) 
                or ((ref_16.xxxxxxxx is not NULL) 
                  or (ref_17.student_id <=
-- 124298522
 ref_17.student_id)))
          on ((1<>1))
        on (ref_16.xxxxxxxx is not NULL)
      on (ref_10.student_id2 is not NULL)
  where (1<>1)), 

jennifer_4 AS (select  
    subq_3.c0 as c0, 
    subq_3.c1 as c1, 
    subq_3.c2 as c2, 
    subq_3.c0 as c3, 
    case when cast(nullif((select student_id from students)
            ,
          (select student_id from students)
            ) as INT) MOD
-- 1882954411
 66 then subq_3.c2 else subq_3.c2 end
       as c4, 
    subq_3.c2 as c5, 
    subq_3.c3 as c6
  from 
    (select  
          ref_18.xxxxxxxx as c0, 
          ref_18.xxxxxxxx as c1, 
          ref_18.xxxxxxxx as c2, 
          ref_18.xxxxxxxx as c3
        from 
          students3 as ref_18
        where ((select student_id from students)
               <=
-- 124298522
 (select student_id from students)
              ) 
          or ((select student_id from students)
               LIKE
-- 1980151787
 (select xxxxxxxx from students3)
              )) as subq_3
  where subq_3.c1 is NULL)
select  
    (select student_id3 from students)
       as c0, 
    ref_21.student_id2 as c1, 
    ref_21.student_id2 as c2, 
    ref_21.student_id2 as c3
  from 
    students as ref_21
  where EXISTS (
    select  
        ref_23.c5 as c0
      from 
        students as ref_22
                right join jennifer_4 as ref_23
                on ((ref_21.student_id is not NULL) 
                    or (ref_21.student_id2 !=
-- 411589867
 ref_22.student_id))
              right join jennifer_0 as ref_24
              on (ref_22.student_id = ref_24.c0 )
            right join jennifer_3 as ref_25
              inner join students as ref_26
              on (ref_25.c3 = ref_26.student_id )
            on (ref_22.student_id = ref_25.c3 )
          inner join students as ref_27
          on ((ref_21.student_id2 ==
-- 1057672633
 ref_21.student_id2) 
              or ((ref_25.c3 MOD
-- 1882954411
 ref_22.student_id3) 
                and ((select xxxxxxxx from students3)
                     is not NULL)))
      where ref_24.c0 is not NULL)
