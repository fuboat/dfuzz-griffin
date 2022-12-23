WITH 
jennifer_0 AS (select  
    case when (1<>1) then subq_0.c5 else subq_0.c5 end
       as c0
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id3 as c3, 
          ref_0.student_id3 as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id2 as c6, 
          ref_0.student_id2 as c7, 
          ref_0.student_id2 as c8, 
          ref_0.student_id2 as c9, 
          ref_0.student_id3 as c10, 
          ref_0.student_id2 as c11, 
          38 as c12, 
          ref_0.student_id3 as c13, 
          ref_0.student_id as c14, 
          ref_0.student_id as c15, 
          ref_0.student_id2 as c16, 
          (select student_id from students)
             as c17, 
          ref_0.student_id2 as c18, 
          ref_0.student_id2 as c19, 
          ref_0.student_id2 as c20
        from 
          students as ref_0
        where case when null >=
-- 697306536
 ref_0.student_id3 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             AND
-- 1228986977
 (select ttt from students3)
            ) as subq_0
  where EXISTS (
    select  
        subq_0.c3 as c0, 
        subq_0.c16 as c1, 
        subq_1.c1 as c2, 
        subq_1.c1 as c3, 
        (select student_id from students)
           as c4, 
        subq_1.c1 as c5, 
        (select student_id3 from students)
           as c6, 
        ascii
-- 656003289
(
          null) as c7, 
        (select student_id4 from students3)
           as c8, 
        subq_1.c1 as c9
      from 
        (select  
              ref_1.student_id as c0, 
              ref_1.student_id3 as c1
            from 
              students as ref_1
            where (null <
-- 2069664446
 null) 
              and (null AND
-- 587044853
 subq_0.c15)) as subq_1
      where (select ttt from students3)
           |
-- 530664456
 null)), 

jennifer_1 AS (select  
    subq_2.c7 as c0, 
    case when subq_2.c7 %
-- 1568037729
 subq_2.c7 then subq_2.c8 else subq_2.c8 end
       as c1, 
    case when (1=1) then subq_2.c4 else subq_2.c4 end
       as c2, 
    case when subq_2.c3 >
-- 49922390
 subq_2.c11 then nullif(subq_2.c7,
        null) else nullif(subq_2.c7,
        null) end
       as c3, 
    (select student_id4 from students3)
       as c4, 
    (select xxxxxxxx from students3)
       as c5, 
    subq_2.c0 as c6, 
    case when (1<>1) then md5
-- 1564572433
(
        (select ttt from students3)
          ) else md5
-- 1564572433
(
        (select ttt from students3)
          ) end
       as c7, 
    subq_2.c7 as c8, 
    subq_2.c5 as c9, 
    subq_2.c4 as c10, 
    subq_2.c3 as c11, 
    subq_2.c12 as c12
  from 
    (select  
          ref_3.ttt as c0, 
          ref_2.student_id3 as c1, 
          ref_2.student_id as c2, 
          ref_3.ttt as c3, 
          ref_3.student_id4 as c4, 
          case when ref_2.student_id2 OR
-- 1313402940
 ref_4.student_id4 then ref_3.ttt else ref_3.ttt end
             as c5, 
          ref_4.ttt as c6, 
          ref_5.xxxxxxxx as c7, 
          ref_2.student_id2 as c8, 
          (select student_id from students)
             as c9, 
          ref_3.ttt as c10, 
          ref_3.xxxxxxxx as c11, 
          ref_2.student_id3 as c12, 
          ref_5.ttt as c13
        from 
          students as ref_2
              inner join students3 as ref_3
                inner join students3 as ref_4
                on ((ref_4.xxxxxxxx <
-- 211871107
 ref_4.xxxxxxxx) 
                    or (ref_3.xxxxxxxx XOR
-- 275250736
 ref_3.student_id4))
              on (ref_2.student_id XOR
-- 1232867007
 ref_4.ttt)
            left join students3 as ref_5
            on (ref_3.student_id4 OR
-- 148053097
 ref_5.ttt)
        where ref_4.xxxxxxxx OR
-- 634539887
 ref_3.xxxxxxxx) as subq_2
  where subq_2.c10 is NULL)
select  
    subq_3.c2 as c0, 
    (select student_id2 from students)
       as c1
  from 
    (select  
          ref_7.c2 as c0, 
          ref_7.c2 as c1, 
          ref_7.c1 as c2, 
          ref_6.student_id2 as c3
        from 
          students as ref_6
            right join jennifer_1 as ref_7
            on (ref_7.c6 |
-- 2105596509
 ref_7.c3)
        where (ref_6.student_id2 is not NULL) 
          or (ref_7.c11 &
-- 2023896073
 ref_7.c9)) as subq_3
  where VALUES
-- 1060085833
(
      subq_3.c3) &
-- 934215677
 subq_3.c2
