WITH 
jennifer_0 AS (select  
    ref_5.xxxxxxxx as c0, 
    ref_9.student_id3 as c1, 
    ref_2.student_id as c2, 
    (select student_id from students)
       as c3, 
    ref_7.student_id3 as c4, 
    ref_3.student_id2 as c5, 
    ref_7.student_id as c6, 
    subq_0.c0 as c7, 
    ref_6.xxxxxxxx as c8, 
    51 as c9, 
    ref_3.student_id3 as c10, 
    ref_7.student_id as c11, 
    ref_3.student_id as c12, 
    ref_3.student_id as c13, 
    ref_6.xxxxxxxx as c14, 
    coalesce(ref_9.student_id,
      5) as c15
  from 
    (select  
              ref_0.student_id3 as c0, 
              ref_0.student_id as c1, 
              ref_0.student_id as c2
            from 
              students as ref_0
            where (1<>1)) as subq_0
        left join students as ref_1
          left join students as ref_2
            right join students as ref_3
            on ((select xxxxxxxx from students3)
                   <=
-- 201305624
 ref_3.student_id)
          on ((ref_1.student_id is not NULL) 
              and (EXISTS (
                select  
                    ref_4.student_id3 as c0, 
                    ref_3.student_id3 as c1, 
                    ref_4.student_id as c2, 
                    ref_2.student_id3 as c3, 
                    (select student_id from students)
                       as c4, 
                    ref_4.student_id2 as c5, 
                    ref_3.student_id2 as c6, 
                    ref_3.student_id as c7, 
                    ref_2.student_id as c8, 
                    ref_2.student_id3 as c9, 
                    ref_3.student_id3 as c10, 
                    ref_3.student_id3 as c11, 
                    (select student_id3 from students)
                       as c12, 
                    ref_3.student_id3 as c13, 
                    ref_2.student_id3 as c14
                  from 
                    students as ref_4
                  where (1=1))))
        on (null %
-- 1125898167
 (select ttt from students3)
              )
      inner join students3 as ref_5
        left join students3 as ref_6
          right join students as ref_7
              left join students3 as ref_8
              on (ref_7.student_id = ref_8.student_id4 )
            inner join students as ref_9
              left join students3 as ref_10
              on (ref_9.student_id3 = ref_10.student_id4 )
            on ((1=1))
          on ((1=1))
        on ((ref_7.student_id2 <
-- 2086206725
 ref_5.student_id4) 
            and ((ref_6.ttt is NULL) 
              and (ref_5.xxxxxxxx OR
-- 1243439214
 8)))
      on ((ref_9.student_id <>
-- 1472713773
 subq_0.c0) 
          or (ref_6.xxxxxxxx LIKE
-- 1113502215
 ref_8.ttt))
  where ref_10.ttt MOD
-- 12260289
 coalesce(subq_0.c2,
      (select student_id from students)
        )), 

jennifer_1 AS (select  
    subq_1.c1 as c0
  from 
    (select  
          ref_12.student_id3 as c0, 
          ref_12.student_id2 as c1
        from 
          students as ref_11
            right join students as ref_12
            on (ref_12.student_id3 is not NULL)
        where ref_12.student_id2 is NULL) as subq_1
  where subq_1.c0 is not NULL), 

jennifer_2 AS (select  
    2 as c0, 
    ref_14.xxxxxxxx as c1, 
    ref_13.student_id3 as c2, 
    ref_13.student_id as c3
  from 
    students as ref_13
      left join students3 as ref_14
      on (ref_14.xxxxxxxx AND
-- 235649157
 ref_13.student_id2)
  where nullif(ref_14.xxxxxxxx,
      ref_14.xxxxxxxx) is not NULL), 

jennifer_3 AS (select  
    subq_2.c4 as c0, 
    subq_2.c3 as c1
  from 
    (select  
          case when ref_15.xxxxxxxx =
-- 1414829150
 ref_15.student_id4 then ref_15.xxxxxxxx else ref_15.xxxxxxxx end
             as c0, 
          ref_15.student_id4 as c1, 
          ref_15.ttt as c2, 
          ref_15.ttt as c3, 
          91 as c4, 
          ref_15.ttt as c5, 
          ref_15.student_id4 as c6, 
          ref_15.xxxxxxxx as c7, 
          ref_15.xxxxxxxx as c8, 
          ref_15.xxxxxxxx as c9, 
          ref_15.student_id4 as c10, 
          ref_15.xxxxxxxx as c11, 
          ref_15.student_id4 as c12, 
          ref_15.xxxxxxxx as c13
        from 
          students3 as ref_15
        where ref_15.ttt MOD
-- 1841585795
 ref_15.xxxxxxxx) as subq_2
  where null &&
-- 524872353
 subq_2.c11)
select  
    ref_16.c0 as c0, 
    subq_3.c2 as c1, 
    ref_16.c10 as c2, 
    4 as c3, 
    subq_3.c3 as c4, 
    ref_16.c0 as c5
  from 
    jennifer_0 as ref_16
      left join (select  
            ref_18.xxxxxxxx as c0, 
            ref_17.c0 as c1, 
            ref_17.c0 as c2, 
            ref_18.xxxxxxxx as c3
          from 
            jennifer_2 as ref_17
              inner join students3 as ref_18
              on (ref_18.ttt is NULL)
          where ref_18.ttt <=
-- 1494613810
 (select xxxxxxxx from students3)
              ) as subq_3
      on (case when (ref_16.c0 ||
-- 1959343768
 null) 
              or (ref_16.c8 =
-- 1414829150
 ref_16.c1) then null else null end
             AND
-- 1781999754
 subq_3.c1)
  where ((1<>1)) 
    or ((VALUES
-- 146266066
(
          subq_3.c2) *
-- 1703964683
 (select ttt from students3)
          ) 
      or ((ref_16.c2 %
-- 2038664370
 ref_16.c12) 
        and (ref_16.c3 <=
-- 1470503465
 ref_16.c14)))
