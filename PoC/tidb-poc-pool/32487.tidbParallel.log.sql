WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    (select student_id3 from students)
       as c1, 
    subq_0.c3 as c2, 
    JSON_UNQUOTE
-- 1940599174
(
      (select xxxxxxxx from students3)
        ) as c3, 
    subq_0.c2 as c4
  from 
    (select  
          ref_1.student_id as c0, 
          atan2
-- 610548850
(
            ref_1.student_id2,
            ref_0.xxxxxxxx) as c1, 
          93 as c2, 
          78 as c3
        from 
          students3 as ref_0
              left join students as ref_1
                  right join students as ref_2
                  on ((select xxxxxxxx from students3)
                         OR
-- 1745790417
 null)
                right join students as ref_3
                on (null <>
-- 1057467587
 (select xxxxxxxx from students3)
                      )
              on (ref_3.student_id =
-- 1389867269
 (select xxxxxxxx from students3)
                    )
            right join students as ref_4
            on (ref_0.xxxxxxxx <>
-- 1469262009
 ref_2.student_id2)
        where (select xxxxxxxx from students3)
             >
-- 1520223205
 ref_0.ttt) as subq_0
  where (subq_0.c0 <>
-- 588219756
 subq_0.c1) 
    and (((subq_0.c2 is NULL) 
        and ((1=1))) 
      and (null *
-- 1409959708
 subq_0.c0))), 

jennifer_1 AS (select  
    nullif(case when case when subq_2.c0 *
-- 150122846
 subq_2.c4 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             ||
-- 1646478179
 subq_2.c0 then subq_2.c0 else subq_2.c0 end
        ,
      subq_2.c5) as c0, 
    case when subq_2.c2 is NULL then subq_2.c4 else subq_2.c4 end
       as c1, 
    subq_2.c4 as c2, 
    subq_2.c1 as c3, 
    subq_2.c1 as c4, 
    subq_2.c4 as c5, 
    96 as c6, 
    subq_2.c0 as c7
  from 
    (select  
          17 as c0, 
          subq_1.c0 as c1, 
          36 as c2, 
          subq_1.c0 as c3, 
          (select ttt from students3)
             as c4, 
          subq_1.c0 as c5
        from 
          (select  
                ref_5.student_id2 as c0
              from 
                students as ref_5
              where (select ttt from students3)
                   ^
-- 410228794
 null) as subq_1
        where (select ttt from students3)
             >=
-- 950390868
 subq_1.c0) as subq_2
  where ((select xxxxxxxx from students3)
         %
-- 572660336
 subq_2.c0) 
    and (subq_2.c4 XOR
-- 1282648518
 subq_2.c0))
select  
    ref_11.c0 as c0
  from 
    jennifer_0 as ref_6
          inner join jennifer_0 as ref_7
            left join students3 as ref_8
            on (ref_7.c1 = ref_8.student_id4 )
          on (EXISTS (
              select  
                  ref_8.ttt as c0
                from 
                  students as ref_9
                where ref_9.student_id3 is not NULL))
        left join students3 as ref_10
          left join jennifer_0 as ref_11
            inner join students3 as ref_12
              inner join jennifer_0 as ref_13
              on (ref_12.student_id4 = ref_13.c0 )
            on ((ref_12.ttt *
-- 200747796
 ref_12.xxxxxxxx) 
                or (ref_13.c2 &
-- 1780695788
 ref_12.ttt))
          on ((1=1))
        on ((ref_11.c0 is NULL) 
            and (ref_10.ttt <>
-- 1967681095
 ref_12.xxxxxxxx))
      left join jennifer_1 as ref_14
      on (ref_10.ttt = ref_14.c1 )
  where (VALUES
-- 893920964
(
        ref_14.c5) >=
-- 624549797
 ref_11.c1) 
    or ((1<>1))
