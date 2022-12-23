WITH 
jennifer_0 AS (select  
    case when EXISTS (
        select  
            ref_4.student_id3 as c0, 
            subq_0.c4 as c1, 
            ref_4.student_id3 as c2, 
            ref_4.student_id3 as c3, 
            subq_0.c7 as c4, 
            subq_0.c2 as c5, 
            subq_0.c8 as c6
          from 
            students as ref_4
          where ((subq_0.c2 is NULL) 
              or ((1<>1))) 
            and ((1=1))) then subq_0.c6 else subq_0.c6 end
       as c0, 
    (select xxxxxxxx from students3)
       as c1, 
    subq_0.c8 as c2, 
    subq_0.c4 as c3, 
    subq_0.c5 as c4, 
    subq_0.c1 as c5, 
    subq_0.c2 as c6, 
    subq_0.c4 as c7, 
    subq_0.c3 as c8, 
    subq_0.c4 as c9, 
    subq_0.c4 as c10
  from 
    (select  
          (select student_id3 from students)
             as c0, 
          ref_0.student_id as c1, 
          ref_1.xxxxxxxx as c2, 
          ref_0.student_id as c3, 
          ref_1.ttt as c4, 
          repeat
-- 310409559
(
            ref_1.xxxxxxxx,
            ref_0.student_id) as c5, 
          ref_1.student_id4 as c6, 
          ref_1.xxxxxxxx as c7, 
          ref_0.student_id2 as c8
        from 
          students as ref_0
            inner join students3 as ref_1
            on (EXISTS (
                select  
                    ref_0.student_id3 as c0, 
                    ref_0.student_id3 as c1, 
                    ref_1.student_id4 as c2, 
                    ref_1.xxxxxxxx as c3, 
                    ref_2.student_id as c4
                  from 
                    students as ref_2
                  where ((1<>1)) 
                    or ((select ttt from students3)
                         <=
-- 745425661
 ref_2.student_id3)))
        where (EXISTS (
            select  
                ref_1.student_id4 as c0
              from 
                students3 as ref_3
              where ref_0.student_id2 OR
-- 1788014412
 ref_1.xxxxxxxx)) 
          or (ref_0.student_id2 OR
-- 1243439214
 ref_0.student_id3)) as subq_0
  where subq_0.c7 AND
-- 559301039
 subq_0.c2), 

jennifer_1 AS (select  
    case when (subq_2.c0 AND
-- 1144278050
 subq_2.c3) 
        and (subq_2.c3 >=
-- 1737518944
 subq_1.c4) then case when subq_2.c3 >=
-- 213801961
 null then (select student_id from students)
           else (select student_id from students)
           end
         else case when subq_2.c3 >=
-- 213801961
 null then (select student_id from students)
           else (select student_id from students)
           end
         end
       as c0, 
    subq_1.c0 as c1, 
    (select student_id from students)
       as c2, 
    (select student_id3 from students)
       as c3, 
    case when (1<>1) then subq_1.c3 else subq_1.c3 end
       as c4, 
    subq_2.c5 as c5, 
    subq_2.c3 as c6, 
    subq_2.c6 as c7, 
    subq_1.c0 as c8, 
    subq_2.c5 as c9
  from 
    (select  
            ref_5.student_id as c0, 
            ref_5.student_id as c1, 
            ref_5.student_id as c2, 
            (select student_id4 from students3)
               as c3, 
            ref_5.student_id3 as c4
          from 
            students as ref_5
          where ref_5.student_id2 is NULL) as subq_1
      right join (select  
            ref_7.xxxxxxxx as c0, 
            ref_6.student_id2 as c1, 
            35 as c2, 
            ref_7.ttt as c3, 
            ref_6.student_id3 as c4, 
            ref_8.student_id as c5, 
            (select student_id4 from students3)
               as c6
          from 
            students as ref_6
              left join students3 as ref_7
                right join students as ref_8
                on ((1<>1))
              on ((1<>1))
          where (ref_7.xxxxxxxx *
-- 8936987
 ref_7.xxxxxxxx) 
            or (ref_8.student_id is not NULL)) as subq_2
      on (mod
-- 1775497886
(
            subq_2.c3,
            subq_2.c0) is NULL)
  where (subq_2.c3 is NULL) 
    or (subq_2.c0 is NULL)), 

jennifer_2 AS (select  
    10 as c0, 
    (select student_id from students)
       as c1, 
    ref_14.ttt as c2, 
    ref_13.student_id4 as c3, 
    ref_14.xxxxxxxx as c4, 
    subq_3.c11 as c5
  from 
    students3 as ref_9
          left join students3 as ref_10
          on ((1=1))
        right join students as ref_11
          left join (select  
                ref_12.student_id2 as c0, 
                ref_12.student_id3 as c1, 
                ref_12.student_id2 as c2, 
                ref_12.student_id as c3, 
                (select xxxxxxxx from students3)
                   as c4, 
                ref_12.student_id as c5, 
                37 as c6, 
                ref_12.student_id as c7, 
                ref_12.student_id2 as c8, 
                ref_12.student_id as c9, 
                ref_12.student_id3 as c10, 
                ref_12.student_id3 as c11, 
                ref_12.student_id as c12, 
                ref_12.student_id as c13, 
                ref_12.student_id3 as c14, 
                ref_12.student_id as c15, 
                69 as c16, 
                ref_12.student_id2 as c17, 
                ref_12.student_id2 as c18, 
                ref_12.student_id3 as c19, 
                ref_12.student_id3 as c20, 
                (select ttt from students3)
                   as c21, 
                ref_12.student_id3 as c22, 
                ref_12.student_id2 as c23, 
                ref_12.student_id2 as c24, 
                ref_12.student_id2 as c25, 
                ref_12.student_id2 as c26, 
                ref_12.student_id as c27, 
                ref_12.student_id2 as c28, 
                ref_12.student_id as c29, 
                ref_12.student_id2 as c30, 
                ref_12.student_id2 as c31, 
                ref_12.student_id2 as c32, 
                ref_12.student_id as c33, 
                ref_12.student_id as c34, 
                ref_12.student_id as c35, 
                ref_12.student_id3 as c36, 
                ref_12.student_id as c37
              from 
                students as ref_12
              where (select xxxxxxxx from students3)
                   OR
-- 1095966189
 null) as subq_3
          on (subq_3.c4 !=
-- 233665123
 subq_3.c22)
        on (ref_9.ttt = subq_3.c21 )
      left join students3 as ref_13
        inner join students3 as ref_14
            right join students3 as ref_15
              left join students as ref_16
              on (ref_15.ttt /
-- 1476153275
 ref_15.xxxxxxxx)
            on ((1<>1))
          right join students as ref_17
          on (ref_15.xxxxxxxx /
-- 2103318776
 ref_14.ttt)
        on (ref_13.student_id4 = ref_15.student_id4 )
      on (ref_9.xxxxxxxx = ref_13.xxxxxxxx )
  where TIMESTAMP
-- 1116323015
(
      VALUES
-- 425380177
(
        subq_3.c22),
      subq_3.c1) OR
-- 1095966189
 null)
select  
    ref_18.c2 as c0
  from 
    jennifer_2 as ref_18
  where case when ELT
-- 1038828826
(
          ref_18.c2,
          ref_18.c4) &
-- 1749698586
 ref_18.c5 then ref_18.c4 else ref_18.c4 end
       LIKE
-- 12260289
 ref_18.c3
